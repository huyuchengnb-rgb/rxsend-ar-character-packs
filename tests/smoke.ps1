#Requires -Version 5.1
# 仅写入本次测试创建的临时目录，不依赖 Steam、网络或发布模型。
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
$root = Split-Path $PSScriptRoot -Parent
$install = Join-Path $root 'scripts/install-ar-packs.ps1'
$verify = Join-Path $root 'scripts/verify-release.ps1'
. (Join-Path $root 'scripts/pack-tools.ps1')
$work = Join-Path ([IO.Path]::GetTempPath()) ("rx-ar-test-" + [guid]::NewGuid().ToString('N'))
$addons = Join-Path $work 'addons'
[void][IO.Directory]::CreateDirectory($addons)
$gemini = $ActiveCatalog | Where-Object Id -eq 'gemini'
$menu = @{ AddonsDir = $addons; LocalDir = $work; Packs = 'gemini' }
function Assert-PackResult($ok, $reason) { if (-not $ok) { throw $reason } }
function Assert-Rejected([scriptblock]$action, [string]$pattern) {
    try { & $action } catch {
        if ($_.Exception.Message -match $pattern) { return }
        throw
    }
    throw "操作应当失败 $pattern"
}
function New-PackFixture($item, $extra = '') {
    $file = Join-Path $work $item.Zip
    $stream = [IO.File]::Create($file)
    $zip = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Create)
    try {
        $keys = @('addon.json', $item.Include, "materials/$($item.Id).vmt", "materials/$($item.Id).vtf")
        $keys += @($RequiredExts | ForEach-Object { ($item.TargetMdl.Replace('\','/') -replace '\.mdl$', '') + $_ })
        if ($extra) { $keys += $extra }
        foreach ($key in $keys) {
            $writer = $zip.CreateEntry($item.AddonFolder + '/' + $key).Open()
            $writer.WriteByte(42)
            $writer.Dispose()
        }
    } finally { $zip.Dispose(); $stream.Dispose() }
    return ((Get-FileHash -LiteralPath $file).Hash + '  ' + $item.Zip)
}
try {
    $sums = Join-Path $work 'SHA256SUMS.txt'
    $rows = @($ActiveCatalog | ForEach-Object { New-PackFixture $_ })
    $rows | Set-Content $sums -Encoding ascii
    & $verify -Dir $work
    & $install @menu -WhatIf
    Assert-PackResult (@(Get-ChildItem $addons).Count -eq 0) '预览写入了目录'
    & $install @menu
    $dest = Join-Path $addons $gemini.AddonFolder
    $sentinel = Join-Path $dest 'old.txt'
    'preserve' | Set-Content $sentinel
    $rows[0] | Set-Content $sums
    Assert-Rejected { & $install @menu } '清单缺少'
    ('0' * 64 + '  ' + $gemini.Zip) | Set-Content $sums
    Assert-Rejected { & $install @menu } 'SHA-256'
    New-PackFixture $gemini 'models/../../other/file.mdl' | Set-Content $sums
    Assert-Rejected { & $install @menu } '无效资源路径'
    $rows[3] = New-PackFixture $gemini
    $rows | Set-Content $sums -Encoding ascii
    $partial = Join-Path $addons ('other/' + ($gemini.TargetMdl -replace '\.mdl$', '.phy'))
    [void][IO.Directory]::CreateDirectory((Split-Path $partial))
    'other' | Set-Content -LiteralPath $partial
    Assert-Rejected { & $install @menu } '冲突'
    Move-Item -LiteralPath (Join-Path $addons 'other') -Destination $work
    # 第二项无法移动时，第一项必须恢复原目录。
    $block = Join-Path $addons $ActiveCatalog[0].AddonFolder
    'block' | Set-Content -LiteralPath $block
    Assert-Rejected { & $install -Packs gemini,deepseek -LocalDir $work -AddonsDir $addons } '非文件夹'
    Assert-PackResult (Test-Path -LiteralPath $sentinel) '回退没有恢复旧目录'
    Move-Item -LiteralPath $block -Destination $work
    & $install -Packs all -AddonsDir $addons -LocalDir $work
    Assert-PackResult (@(Get-ChildItem -LiteralPath $addons).Count -eq 4) '全装失败'
    Assert-PackResult (@(Get-ChildItem (Join-Path $work 'rx-ar-backups') -Recurse -Filter old.txt).Count -eq 1) '未备份旧目录'
    & $install @menu -Uninstall
    Assert-PackResult (-not (Test-Path $dest)) '卸载失败'
    Assert-PackResult (@(Get-ChildItem $addons).Count -eq 3) '影响其他包'
    $claude = $ActiveCatalog | Where-Object Id -eq 'claude'
    Assert-PackResult ($claude.Zip -eq 'claude-ar-deadshot-v5.zip') '默认文件名必须为 V5'
    Select-PackArchive $claude 'v1.1.1' '' $null
    Assert-PackResult ($claude.Zip -eq 'claude-ar-deadshot-v5.zip') 'v1.1.1 死射应为 V5'
    Select-PackArchive $claude 'v1.1.0' '' $null
    Assert-PackResult ($claude.Zip -eq 'claude-ar-deadshot-v4.zip') '旧版回退选择失败'
    New-PackFixture $claude | Set-Content $sums -Encoding ascii
    & $verify -Dir $work -Packs claude
    & $install -Packs claude -LocalDir $work -AddonsDir $addons
    foreach ($tag in @('latest','v1.1.2','v1.1.1','v1.1.0')) {
        $testPack = $gemini.PSObject.Copy()
        Select-PackArchive $testPack $tag '' $null
        $expected = if ($tag -in @('latest','v1.1.2')) { 'v5' } else { 'v4' }
        Assert-PackResult ($testPack.Zip -eq "gemini-ar-thunder-$expected.zip") "雷暴 $tag 版本错误"
    }
    Assert-Rejected { Select-PackArchive $gemini 'v1.0.0' '' $null } '未提供雷暴'
    # 两版 ZIP 同时存在时按离线清单选择，避免残留文件干扰。
    $oldGemini = $gemini.PSObject.Copy()
    Select-PackArchive $oldGemini 'v1.1.1' '' $null
    New-PackFixture $oldGemini | Set-Content $sums -Encoding ascii
    & $verify -Dir $work -Packs gemini
    & $install @menu
    $rows[3] | Set-Content $sums -Encoding ascii
    & $verify -Dir $work -Packs gemini
    Write-Host 'PASS'
} finally {
    $folder = Get-Item -LiteralPath $work
    if ($folder.FullName -eq $work -and $folder.Name -match '^rx-ar-test-[a-f0-9]{32}$' -and
        $folder.Parent.FullName -eq [IO.Path]::GetTempPath().TrimEnd('\') -and
        -not ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Remove-Item -LiteralPath $folder.FullName -Force -Recurse
    }
}
