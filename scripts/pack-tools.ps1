#Requires -Version 5.1
# 安装和离线检查共用同一份角色目录与归档规则。
Add-Type -AssemblyName System.IO.Compression.FileSystem
$Repo = "huyuchengnb-rgb/rxsend-ar-character-packs"

$Catalog = @(
    [PSCustomObject]@{
        Id          = "deepseek"
        Role        = "AR 急袭"
        Name        = "DeepSeek 大肥鱼（死亡布娃娃修正版）"
        Zip         = "deepseek-ar-range.zip"
        AddonFolder = "deepseek娘替换ar急袭"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_range.mdl"
        Include     = "models/rxsend_deepseek_ar/native_positions_ragfix.mdl"
        Legacy      = $false
    },
    [PSCustomObject]@{
        Id          = "gpt"
        Role        = "AR 突击"
        Name        = "GPT 娘（死亡布娃娃修正版）"
        Zip         = "gpt-ar-assault.zip"
        AddonFolder = "gpt娘替换AR突击"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_assault.mdl"
        Include     = "models/rxsend_gpt_ar_assault/native_positions_ragfix.mdl"
        Legacy      = $false
    },
    [PSCustomObject]@{
        Id          = "claude"
        Role        = "AR 死射"
        Name        = "Claude 娘（V5 脚踝修正版）"
        Zip         = "claude-ar-deadshot-v5.zip"
        AddonFolder = "ar死射（不是区）Claude娘模型替换"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_elite.mdl"
        Include     = "models/rxsend_claude_deadshot/native_ratios_r2.mdl"
        Legacy      = $false
    },
    [PSCustomObject]@{
        Id          = "gemini"
        Role        = "AR 雷暴"
        Name        = "Gemini 娘 · Chiffon Gemini 4 Carbon（V5 第一人称修正版）"
        Zip         = "gemini-ar-thunder-v5.zip"
        AddonFolder = "rx_ar_thunder_gemini_carbon"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_heavy.mdl"
        Include     = "models/rx_thunder_carbon/native_v4.mdl"
        Legacy      = $false
    },
    [PSCustomObject]@{
        Id          = "gemini-legacy"
        Role        = "AR 雷暴（旧版）"
        Name        = "旧 Gemini 娘（已下架，仅支持清理）"
        Zip         = "gemini-ar-thunder-bodyform.zip"
        AddonFolder = "Gemini AR Heavy Optimized"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_heavy.mdl"
        Legacy      = $true
    }
)

$ActiveCatalog = @($Catalog | Where-Object { -not $_.Legacy })


$RequiredExts = @('.mdl', '.vvd', '.dx90.vtx', '.dx80.vtx', '.phy')

# 旧发行版仍使用原文件名。离线时以同目录清单为准。
function Select-PackArchive($Pack, [string]$ReleaseTag, [string]$Folder, [hashtable]$Digests) {
    switch ($Pack.Id) {
        'claude' {
            $old = 'claude-ar-deadshot-v4.zip'
            $oldTags = @('v1.0.0','v1.1.0')
            $fix = '脚踝修正'
        }
        'gemini' {
            $old = 'gemini-ar-thunder-v4.zip'
            $oldTags = @('v1.1.0','v1.1.1')
            $fix = '第一人称手臂修正'
            if (-not $Folder -and $ReleaseTag -eq 'v1.0.0') { throw 'v1.0.0 未提供雷暴，请选 v1.1.0 或更新版本。' }
        }
        default { return }
    }
    if ($Folder) {
        if ($null -ne $Digests) {
            $useOld = $Digests.ContainsKey($old) -and -not $Digests.ContainsKey($Pack.Zip)
        } else {
            $useOld = (Test-Path -LiteralPath (Join-Path $Folder $old)) -and
                      -not (Test-Path -LiteralPath (Join-Path $Folder $Pack.Zip))
        }
    } else { $useOld = $ReleaseTag -in $oldTags }
    if ($useOld) {
        $Pack.Zip = $old
        Write-Warning "已选择 $($Pack.Role) V4，不含 V5 $fix。"
    }
}

function Read-PackHashes([string]$File) {
    $hashes = @{}
    foreach ($line in Get-Content -LiteralPath $File -Encoding UTF8) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        if ($line -notmatch '^\s*([a-fA-F0-9]{64})\s+\*?([^/\\]+?)\s*$') {
            throw "校验清单格式不正确：$File"
        }
        if ($hashes.ContainsKey($Matches[2])) { throw "校验清单有重复文件名：$($Matches[2])" }
        $hashes[$Matches[2]] = $Matches[1]
    }
    return $hashes
}

# 不指定 Stage 时只校验。只接受目录表中的根目录与已知类型的游戏资源。
function Read-PackArchive {
    param($Pack, [string]$ZipPath, [hashtable]$Hashes, [hashtable]$Owners, [string]$Stage)
    if ($null -ne $Hashes) {
        if (-not $Hashes.ContainsKey($Pack.Zip)) { throw "清单缺少 $($Pack.Zip)" }
        if ((Get-FileHash -LiteralPath $ZipPath -Algorithm SHA256).Hash -ne $Hashes[$Pack.Zip]) {
            throw "$($Pack.Zip) 的 SHA-256 不匹配，请重新下载。"
        }
    }
    $zip = [IO.Compression.ZipFile]::OpenRead($ZipPath)
    try {
        $entries = @{}
        $prefix = $Pack.AddonFolder + '/'
        $total = 0L
        foreach ($entry in $zip.Entries) {
            $path = $entry.FullName.Replace('\', '/')
            if ($path.EndsWith('/')) { continue }
            if ($path -in @('安装说明.txt', '安装说明.md', 'SHA256.txt')) { continue }
            if (-not $path.StartsWith($prefix, [StringComparison]::Ordinal)) {
                throw "压缩包根目录不匹配：$path"
            }
            $rel = $path.Substring($prefix.Length)
            if ($rel -notmatch '^(addon\.json|models/.+\.(mdl|vvd|vtx|phy)|materials/.+\.(vmt|vtf))$' -or
                $rel -match '[:*?"<>|\x00-\x1F]|//|[ .](/|$)|(^|/)(con|prn|aux|nul|com[1-9]|lpt[1-9])(\.|/|$)') {
                throw "无效资源路径：$path"
            }
            $total += $entry.Length
            if ($entry.Length -le 0 -or $total -gt 1GB) { throw "资源大小异常：$path" }
            if ($entries.ContainsKey($rel)) { throw "包内路径重复：$rel" }
            $entries[$rel] = $entry
            if ($rel -ne 'addon.json') {
                if ($Owners.ContainsKey($rel)) { throw "跨包路径冲突：$rel，涉及 $($Owners[$rel]) 与 $($Pack.Zip)" }
                $Owners[$rel] = $Pack.Zip
            }
        }
        $stem = $Pack.TargetMdl.Replace('\','/') -replace '\.mdl$', ''
        $required = @('addon.json', $Pack.Include) + @($RequiredExts | ForEach-Object { $stem + $_ })
        foreach ($key in $required) {
            if (-not $entries.ContainsKey($key)) { throw "$($Pack.Zip) 缺少 $key" }
        }
        if (-not ($entries.Keys -like 'materials/*.vmt') -or -not ($entries.Keys -like 'materials/*.vtf')) {
            throw "$($Pack.Zip) 缺少材质或贴图"
        }
        if ($Stage) {
            $root = [IO.Path]::GetFullPath((Join-Path $Stage $Pack.AddonFolder)) + '\'
            foreach ($key in $entries.Keys) {
                $out = [IO.Path]::GetFullPath((Join-Path $root $key))
                if (-not $out.StartsWith($root, [StringComparison]::OrdinalIgnoreCase)) { throw '解压路径越界' }
                [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($out))
                [IO.Compression.ZipFileExtensions]::ExtractToFile($entries[$key], $out, $false)
            }
        }
        Write-Host "[通过] $($Pack.Role) / $($entries.Count) 个文件 / $($Pack.Zip)"
    } finally {
        $zip.Dispose()
    }
}
