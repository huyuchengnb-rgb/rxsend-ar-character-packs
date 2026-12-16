#Requires -Version 5.1
<#
.SYNOPSIS
    RXSend / MIO AR 机器人美化包 Windows 一键安装、冲突检测与卸载脚本。
.DESCRIPTION
    自动定位 Steam 下的 GarrysMod\garrysmod\addons 目录，支持从 GitHub Releases 下载或读取本地
    ZIP 包，自动核对 SHA-256、扫描同路径旧美化冲突，并按正确目录层级解压（避免多层嵌套）。
    在架包含急袭 DeepSeek、突击 GPT、死射 Claude 与雷暴 Gemini（Chiffon Gemini 4 Carbon V4）。
    旧版雷暴包（Gemini AR Heavy Optimized）已下架，保留 -Packs gemini-legacy -Uninstall 清理支持。
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs all
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs claude,deepseek
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -CheckConflicts
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs gemini,gemini-legacy -Uninstall
#>

[CmdletBinding(SupportsShouldProcess)]
param(
    [string[]]$Packs = @(),

    [string]$AddonsDir = "",

    [string]$Tag = "latest",

    [string]$LocalDir = "",

    [switch]$CheckConflicts,

    [switch]$Uninstall,

    [switch]$SkipVerify,

    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
$shared = Join-Path $PSScriptRoot 'pack-tools.ps1'
if (-not (Test-Path -LiteralPath $shared -PathType Leaf)) {
    throw '缺少 pack-tools.ps1，请解压完整的 scripts 文件夹。下载地址 https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/archive/refs/heads/main.zip'
}
. $shared
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Find-GModAddonsDir {
    $candidates = New-Object System.Collections.Generic.List[string]
    $steamRoots = New-Object System.Collections.Generic.List[string]

    foreach ($regPath in @("HKCU:\Software\Valve\Steam", "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam", "HKLM:\SOFTWARE\Valve\Steam")) {
        if (Test-Path $regPath) {
            $props = Get-ItemProperty -Path $regPath -ErrorAction SilentlyContinue
            foreach ($propName in @("SteamPath", "InstallPath")) {
                if ($props.PSObject.Properties[$propName] -and -not [string]::IsNullOrWhiteSpace($props.$propName)) {
                    $p = $props.$propName.Replace('/', '\')
                    if (-not $steamRoots.Contains($p)) { $steamRoots.Add($p) }
                }
            }
        }
    }

    foreach ($common in @("C:\Program Files (x86)\Steam", "C:\Steam", "D:\Steam", "D:\SteamLibrary", "E:\SteamLibrary")) {
        if ((Test-Path $common) -and (-not $steamRoots.Contains($common))) {
            $steamRoots.Add($common)
        }
    }

    foreach ($root in $steamRoots) {
        $candidates.Add((Join-Path $root "steamapps\common\GarrysMod\garrysmod\addons"))
        $vdf = Join-Path $root "steamapps\libraryfolders.vdf"
        if (Test-Path -LiteralPath $vdf) {
            foreach ($line in (Get-Content -LiteralPath $vdf -ErrorAction SilentlyContinue)) {
                if ($line -match '"path"\s+"([^"]+)"') {
                    $libPath = $matches[1] -replace '\\\\', '\'
                    $candidates.Add((Join-Path $libPath "steamapps\common\GarrysMod\garrysmod\addons"))
                }
            }
        }
    }

    foreach ($cand in ($candidates | Select-Object -Unique)) {
        if (Test-Path -LiteralPath $cand) {
            return (Resolve-Path -LiteralPath $cand).Path
        }
    }
    return $null
}

function Get-ReleaseDownloadUrl([string]$FileName) {
    if ($Tag -eq "latest") {
        return "https://github.com/$Repo/releases/latest/download/$FileName"
    }
    return "https://github.com/$Repo/releases/download/$Tag/$FileName"
}

function Test-GModRunning {
    $procs = Get-Process -Name "gmod", "gmod_win64", "hl2" -ErrorAction SilentlyContinue
    return ($null -ne $procs -and @($procs).Count -gt 0)
}

function Find-TargetConflicts([string]$AddonsPath, [object[]]$SelectedItems) {
    $results = @()
    if (-not (Test-Path -LiteralPath $AddonsPath)) { return $results }
    $dirs = Get-ChildItem -LiteralPath $AddonsPath -Directory -ErrorAction SilentlyContinue
    foreach ($item in $SelectedItems) {
        foreach ($d in $dirs) {
            $stem = Join-Path $d.FullName ($item.TargetMdl.Substring(0, $item.TargetMdl.Length - 4))
            $hits = @($RequiredExts | Where-Object { Test-Path -LiteralPath ($stem + $_) -PathType Leaf })
            if ($hits.Count) {
                $isOwn = $d.Name.Equals($item.AddonFolder, [System.StringComparison]::OrdinalIgnoreCase)
                $results += [PSCustomObject]@{
                    PackId      = $item.Id
                    Role        = $item.Role
                    FolderName  = $d.Name
                    FullPath    = $d.FullName
                    Matching    = $hits -join ", "
                    IsCurrent   = $isOwn
                }
            }
        }
    }
    return $results
}

function Resolve-SelectedPacks([string[]]$RawPacks, [bool]$IsUninstallMode) {
    $menuList = if ($IsUninstallMode) { $Catalog } else { $ActiveCatalog }
    $tokens = @()
    foreach ($p in $RawPacks) {
        if (-not [string]::IsNullOrWhiteSpace($p)) {
            $tokens += ($p -split '[,\s]+' | Where-Object { $_ -ne '' })
        }
    }

    if ($tokens.Count -eq 0) {
        Write-Host ""
        if ($IsUninstallMode) {
            Write-Host "请选择要卸载的美化包：" -ForegroundColor Cyan
        } else {
            Write-Host "请选择要安装的美化包：" -ForegroundColor Cyan
        }
        for ($i = 0; $i -lt $menuList.Count; $i++) {
            Write-Host ("  [{0}] {1} -> {2}" -f ($i + 1), $menuList[$i].Role, $menuList[$i].Name)
        }
        Write-Host ("  [A] 全部 {0} 款当前版本" -f $ActiveCatalog.Count)
        Write-Host "  [Q] 退出"
        $choice = Read-Host "输入编号（可多选，如 1,3 或 A）"
        if ([string]::IsNullOrWhiteSpace($choice) -or $choice.Trim().ToUpperInvariant() -eq "Q") {
            return @()
        }
        $tokens = $choice -split '[,\s]+' | Where-Object { $_ -ne '' }
    }

    $selected = @()
    $seenIds = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($t in $tokens) {
        $norm = $t.Trim().ToLowerInvariant()
        if ($norm -eq "all" -or $norm -eq "a") {
            return @($ActiveCatalog)
        }
        if ($norm -match '^[1-9]$') {
            $idx = [int]$norm - 1
            if ($idx -ge 0 -and $idx -lt $menuList.Count) {
                $item = $menuList[$idx]
                if ($seenIds.Add($item.Id)) { $selected += $item }
                continue
            }
            throw "编号超出范围：$t（可选 1-$($menuList.Count) 或 A）"
        }
        $match = $Catalog | Where-Object { $_.Id -eq $norm } | Select-Object -First 1
        if ($null -eq $match) {
            throw "未知的美化包标识：$t（在架可选：deepseek, gpt, claude, gemini, all；卸载额外支持 gemini-legacy）"
        }
        if ((-not $IsUninstallMode) -and $match.Legacy) {
            throw "$($match.Role) -> $($match.Name) 已下架，无法安装（新版 Gemini 请使用 -Packs gemini）。如需清理旧版文件夹，请附加 -Packs gemini-legacy -Uninstall。"
        }
        if ($seenIds.Add($match.Id)) { $selected += $match }
    }
    return @($selected)
}


if (-not $AddonsDir) { $AddonsDir = Find-GModAddonsDir }
if (-not $AddonsDir) { $AddonsDir = Read-Host '输入 GarrysMod\garrysmod\addons 完整路径' }
if (-not $AddonsDir -or -not (Test-Path -LiteralPath $AddonsDir -PathType Container)) { throw '未找到 addons 目录' }
$AddonsDir = (Resolve-Path -LiteralPath $AddonsDir).Path
Write-Host "目标目录  $AddonsDir"
if ($CheckConflicts) {
    $found = @(Find-TargetConflicts -AddonsPath $AddonsDir -SelectedItems $ActiveCatalog)
    foreach ($hit in $found) {
        $label = if ($hit.IsCurrent) { '同名目录' } else { '其他目录' }
        Write-Host "[$label] $($hit.Role) / $($hit.FolderName) / $($hit.Matching)"
    }
    Write-Host "找到 $($found.Count) 项。仅检查解包目录，GMA 与工坊挂载需另查。"
    return
}
$selected = @(Resolve-SelectedPacks -RawPacks $Packs -IsUninstallMode ([bool]$Uninstall))
if (-not $selected.Count) { return }
if (-not $Uninstall) {
    $others = @(Find-TargetConflicts -AddonsPath $AddonsDir -SelectedItems $selected |
        Where-Object { -not $_.IsCurrent })
    foreach ($hit in $others) { Write-Warning "$($hit.Role) 同路径文件 $($hit.FullPath) / $($hit.Matching)" }
    if ($others.Count -and -not $Force) { throw '请先移出冲突目录，或使用 -Force 保留冲突并继续。' }
}
if ((Test-GModRunning) -and -not ($Force -or $WhatIfPreference)) { throw '请先退出 GMod。' }
if ($Tag -notmatch '^[a-zA-Z0-9][a-zA-Z0-9._-]*$') { throw '无效的发行标签。' }
$parent = Split-Path -Parent $AddonsDir
if (-not $parent) { throw '请勿指定磁盘根目录。' }
$action = if ($Uninstall) { '移至备份' } else { '校验并安装' }
if (-not $PSCmdlet.ShouldProcess($AddonsDir, "$action / $($selected.Id -join ', ')")) { return }

# 下载、解压、备份均位于 addons 外的同一磁盘。全部通过后才移动旧版。
$runId = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [guid]::NewGuid().ToString('N')
$stage = Join-Path $parent ".rx-ar-$runId"
$backup = Join-Path (Join-Path $parent 'rx-ar-backups') $runId
$saved = @()
$installed = @()
$keepStage = $false
if ((Test-Path -LiteralPath $stage) -or (Test-Path -LiteralPath $backup)) { throw '临时路径已存在' }
try {
    if (-not $Uninstall) {
        [void][IO.Directory]::CreateDirectory($stage)
        if ($LocalDir) { $LocalDir = (Resolve-Path -LiteralPath $LocalDir).Path }
        function Get-PackFile([string]$Name) {
            if ($LocalDir) { return (Join-Path $LocalDir $Name) }
            $file = Join-Path $stage $Name
            Write-Host "正在下载 $Name"
            Invoke-WebRequest -Uri (Get-ReleaseDownloadUrl $Name) -OutFile $file -UseBasicParsing
            return $file
        }
        $hashes = $null
        if ($SkipVerify) { Write-Warning '已跳过 SHA-256，仍会检查包内结构。' }
        else { $hashes = Read-PackHashes (Get-PackFile 'SHA256SUMS.txt') }
        if ($selected.Id -contains 'claude') { Select-ClaudeArchive $Tag $LocalDir $hashes }
        $owners = @{}
        foreach ($item in $selected) {
            Read-PackArchive -Pack $item -ZipPath (Get-PackFile $item.Zip) -Hashes $hashes -Owners $owners -Stage $stage
        }
    }
    foreach ($item in $selected) {
        $name = $item.AddonFolder
        $dest = Join-Path $AddonsDir $name
        if (Test-Path -LiteralPath $dest) {
            $old = Get-Item -LiteralPath $dest -Force
            if (-not $old.PSIsContainer -or ($old.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "跳过链接或非文件夹路径 $dest"
            }
            [void][IO.Directory]::CreateDirectory($backup)
            [IO.Directory]::Move($dest, (Join-Path $backup $name))
            $saved += $name
        }
        if (-not $Uninstall) {
            [IO.Directory]::Move((Join-Path $stage $name), $dest)
            $installed += $name
        }
    }
    if ($saved.Count) { Write-Host "可恢复的备份  $backup" }
    if ($installed.Count) { Write-Host "已安装 $($installed.Count) 款。启动 Garry's Mod 后生效。" }
    if ($Uninstall) { Write-Host "已移出 $($saved.Count) 款。" }
} catch {
    $failure = $_
    try {
        foreach ($name in $installed) {
            [IO.Directory]::Move((Join-Path $AddonsDir $name), (Join-Path $stage $name))
        }
        foreach ($name in $saved) {
            [IO.Directory]::Move((Join-Path $backup $name), (Join-Path $AddonsDir $name))
        }
    } catch {
        $keepStage = $true
        throw "自动还原未完成。请检查 $backup 和 $stage 。原错误 $failure 。还原错误 $_"
    }
    throw $failure
} finally {
    if (-not $keepStage -and (Test-Path -LiteralPath $stage)) {
        $tmp = Get-Item -LiteralPath $stage -Force
        if ($tmp.FullName -eq $stage -and $tmp.Parent.FullName -eq $parent -and
            $tmp.Name -eq ".rx-ar-$runId" -and -not ($tmp.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            Remove-Item -LiteralPath $stage -Recurse -Force
        }
    }
}
