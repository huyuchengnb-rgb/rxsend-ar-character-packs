#Requires -Version 5.1
<#
.SYNOPSIS
    RXSend / MIO AR 机器人美化包 Windows 一键安装、冲突检测与卸载脚本。
.DESCRIPTION
    自动定位 Steam 下的 GarrysMod\garrysmod\addons 目录，支持从 GitHub Releases 下载或读取本地
    ZIP 包，自动核对 SHA-256、扫描同路径旧美化冲突，并按正确目录层级解压（避免多层嵌套）。
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs all
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs claude,gemini
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -CheckConflicts
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs all -Uninstall
#>

[CmdletBinding()]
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
Add-Type -AssemblyName System.IO.Compression.FileSystem
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Repo = "huyuchengnb-rgb/rxsend-ar-character-packs"

$Catalog = @(
    [PSCustomObject]@{
        Id          = "deepseek"
        Role        = "AR 急袭"
        Name        = "DeepSeek 大肥鱼（死亡布娃娃修正版）"
        Zip         = "deepseek-ar-range.zip"
        AddonFolder = "deepseek娘替换ar急袭"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_range.mdl"
    },
    [PSCustomObject]@{
        Id          = "gpt"
        Role        = "AR 突击"
        Name        = "GPT 娘（死亡布娃娃修正版）"
        Zip         = "gpt-ar-assault.zip"
        AddonFolder = "gpt娘替换AR突击"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_assault.mdl"
    },
    [PSCustomObject]@{
        Id          = "claude"
        Role        = "AR 死射"
        Name        = "Claude 娘（V4 裙摆修正版）"
        Zip         = "claude-ar-deadshot-v4.zip"
        AddonFolder = "ar死射（不是区）Claude娘模型替换"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_elite.mdl"
    },
    [PSCustomObject]@{
        Id          = "gemini"
        Role        = "AR 雷暴"
        Name        = "Gemini 娘（身形修正版）"
        Zip         = "gemini-ar-thunder-bodyform.zip"
        AddonFolder = "Gemini AR Heavy Optimized"
        TargetMdl   = "models\rx_mio\lapupu\andersonrobotics\falcon_heavy.mdl"
    }
)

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

    foreach ($root in @($steamRoots)) {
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
    $procs = Get-Process -Name "gmod", "hl2" -ErrorAction SilentlyContinue
    return ($null -ne $procs -and @($procs).Count -gt 0)
}

function Find-TargetConflicts([string]$AddonsPath, [object[]]$SelectedItems) {
    $results = @()
    if (-not (Test-Path -LiteralPath $AddonsPath)) { return $results }
    $dirs = Get-ChildItem -LiteralPath $AddonsPath -Directory -ErrorAction SilentlyContinue
    foreach ($item in $SelectedItems) {
        foreach ($d in $dirs) {
            $mdlCheck = Join-Path $d.FullName $item.TargetMdl
            if (Test-Path -LiteralPath $mdlCheck) {
                $isOwn = $d.Name.Equals($item.AddonFolder, [System.StringComparison]::OrdinalIgnoreCase)
                $results += [PSCustomObject]@{
                    PackId      = $item.Id
                    Role        = $item.Role
                    FolderName  = $d.Name
                    FullPath    = $d.FullName
                    TargetMdl   = $item.TargetMdl
                    IsCurrent   = $isOwn
                }
            }
        }
    }
    return $results
}

function Resolve-SelectedPacks([string[]]$RawPacks) {
    $tokens = @()
    foreach ($p in $RawPacks) {
        if (-not [string]::IsNullOrWhiteSpace($p)) {
            $tokens += ($p -split '[,\s]+' | Where-Object { $_ -ne '' })
        }
    }

    if ($tokens.Count -eq 0) {
        Write-Host ""
        Write-Host "请选择要操作的美化包：" -ForegroundColor Cyan
        for ($i = 0; $i -lt $Catalog.Count; $i++) {
            Write-Host ("  [{0}] {1} -> {2}" -f ($i + 1), $Catalog[$i].Role, $Catalog[$i].Name)
        }
        Write-Host "  [A] 全部 4 款"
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
            return @($Catalog)
        }
        if ($norm -match '^[1-4]$') {
            $item = $Catalog[[int]$norm - 1]
            if ($seenIds.Add($item.Id)) { $selected += $item }
            continue
        }
        $match = $Catalog | Where-Object { $_.Id -eq $norm } | Select-Object -First 1
        if ($null -eq $match) {
            throw "未知的美化包标识：$t（可选：deepseek, gpt, claude, gemini, all）"
        }
        if ($seenIds.Add($match.Id)) { $selected += $match }
    }
    return @($selected)
}

function Extract-AddonFolder([string]$ZipPath, [string]$DestAddonsDir, [string]$ExpectedFolderName) {
    $zip = [System.IO.Compression.ZipFile]::OpenRead($ZipPath)
    try {
        $addonRoot = $null
        foreach ($entry in $zip.Entries) {
            $norm = $entry.FullName.Replace('\', '/')
            $parts = $norm -split '/'
            if ($parts.Length -ge 2 -and ($parts[1] -eq 'models' -or $parts[1] -eq 'materials' -or $parts[1] -eq 'addon.json')) {
                $addonRoot = $parts[0]
                break
            }
        }
        if ([string]::IsNullOrWhiteSpace($addonRoot)) {
            throw "压缩包中未检测到包含 models/ 或 addon.json 的 addon 目录：$ZipPath"
        }

        $targetDir = Join-Path $DestAddonsDir $addonRoot
        if (Test-Path -LiteralPath $targetDir) {
            Remove-Item -LiteralPath $targetDir -Recurse -Force
        }
        New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

        $prefix = "$addonRoot/"
        foreach ($entry in $zip.Entries) {
            $norm = $entry.FullName.Replace('\', '/')
            if (-not $norm.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) { continue }
            if ($norm.EndsWith('/')) { continue }

            $rel = $norm.Substring($prefix.Length).Replace('/', '\')
            $outFile = Join-Path $targetDir $rel
            $outParent = Split-Path -Path $outFile -Parent
            if (-not (Test-Path -LiteralPath $outParent)) {
                New-Item -ItemType Directory -Force -Path $outParent | Out-Null
            }
            [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $outFile, $true)
        }
        return $targetDir
    } finally {
        $zip.Dispose()
    }
}

# --- 主流程 ---

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  RXSend / MIO AR 机器人美化包管理工具" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

if ([string]::IsNullOrWhiteSpace($AddonsDir)) {
    $AddonsDir = Find-GModAddonsDir
    if ([string]::IsNullOrWhiteSpace($AddonsDir)) {
        Write-Host "[WARN] 未能自动检测到 GarrysMod\garrysmod\addons 目录。" -ForegroundColor Yellow
        $AddonsDir = Read-Host "请手动输入 GarrysMod\garrysmod\addons 完整路径"
    }
}

if (-not (Test-Path -LiteralPath $AddonsDir)) {
    Write-Error "指定的 addons 目录不存在：$AddonsDir"
    exit 1
}
$AddonsDir = (Resolve-Path -LiteralPath $AddonsDir).Path
Write-Host "[INFO] 目标 addons 目录：$AddonsDir" -ForegroundColor Green

if ($CheckConflicts) {
    Write-Host ""
    Write-Host "=== 扫描 AR 机器人同路径美化文件夹 ===" -ForegroundColor White
    $found = @(Find-TargetConflicts -AddonsPath $AddonsDir -SelectedItems $Catalog)
    if ($found.Count -eq 0) {
        Write-Host "  [OK] 当前 addons 目录中未发现替换 AR 急袭/突击/死射/雷暴的解包文件夹。" -ForegroundColor Green
    } else {
        foreach ($f in $found) {
            $tagLabel = if ($f.IsCurrent) { "[本合集]" } else { "[潜在冲突/旧包]" }
            $color = if ($f.IsCurrent) { "Cyan" } else { "Yellow" }
            Write-Host ("  {0} {1} -> {2} ({3})" -f $tagLabel, $f.Role, $f.FolderName, $f.TargetMdl) -ForegroundColor $color
        }
        Write-Host ""
        Write-Host "  提示：本扫描仅检查解包文件夹，若存在同角色 .gma 文件请一并检查。" -ForegroundColor DarkGray
    }
    exit 0
}

if ((Test-GModRunning) -and (-not $Force)) {
    Write-Host "[WARN] 检测到 Garry's Mod 正在运行，请先彻底退出游戏再安装或卸载（如确认忽略可附加 -Force）。" -ForegroundColor Red
    exit 1
}

$Selected = @(Resolve-SelectedPacks -RawPacks $Packs)
if ($Selected.Count -eq 0) {
    Write-Host "未选择任何美化包，已退出。" -ForegroundColor Yellow
    exit 0
}

if ($Uninstall) {
    Write-Host ""
    Write-Host "=== 卸载所选美化包 ===" -ForegroundColor White
    foreach ($item in $Selected) {
        $dirPath = Join-Path $AddonsDir $item.AddonFolder
        if (Test-Path -LiteralPath $dirPath) {
            Remove-Item -LiteralPath $dirPath -Recurse -Force
            Write-Host "  [OK] 已移除：$($item.AddonFolder) ($($item.Role))" -ForegroundColor Green
        } else {
            Write-Host "  [--] 未安装：$($item.AddonFolder) ($($item.Role))" -ForegroundColor DarkGray
        }
    }
    Write-Host ""
    Write-Host "卸载完成。重新启动 Garry's Mod 生效。" -ForegroundColor Green
    exit 0
}

# 安装前检测非本合集同名文件夹的同路径冲突
$conflicts = @(Find-TargetConflicts -AddonsPath $AddonsDir -SelectedItems $Selected | Where-Object { -not $_.IsCurrent })
if ($conflicts.Count -gt 0) {
    Write-Host ""
    Write-Host "[WARN] 检测到以下旧美化/其他 addon 替换了相同的 AR 模型路径：" -ForegroundColor Yellow
    foreach ($c in $conflicts) {
        Write-Host ("  - {0}: {1} ({2})" -f $c.Role, $c.FolderName, $c.TargetMdl) -ForegroundColor Yellow
    }
    if (-not $Force) {
        Write-Host "建议先移出上述冲突文件夹再安装，或附加 -Force 继续。" -ForegroundColor Yellow
        exit 1
    }
}

$TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("rxsend-ar-packs-" + [Guid]::NewGuid().ToString("N").Substring(0, 8))
New-Item -ItemType Directory -Force -Path $TempDir | Out-Null

try {
    $ExpectedHashes = @{}
    if (-not $SkipVerify) {
        $sumsPath = if (-not [string]::IsNullOrWhiteSpace($LocalDir)) {
            Join-Path $LocalDir "SHA256SUMS.txt"
        } else {
            $dlSums = Join-Path $TempDir "SHA256SUMS.txt"
            Write-Host "[INFO] 下载校验清单 SHA256SUMS.txt..." -ForegroundColor Cyan
            Invoke-WebRequest -Uri (Get-ReleaseDownloadUrl "SHA256SUMS.txt") -OutFile $dlSums -UseBasicParsing
            $dlSums
        }

        if (Test-Path -LiteralPath $sumsPath) {
            foreach ($line in (Get-Content -LiteralPath $sumsPath -Encoding UTF8)) {
                if ($line -match '^\s*([0-9a-fA-F]{64})\s+\*?(.+?)\s*$') {
                    $ExpectedHashes[$matches[2].Trim()] = $matches[1].ToLowerInvariant()
                }
            }
        } else {
            Write-Warning "未找到 SHA256SUMS.txt，将跳过哈希核对。"
        }
    }

    foreach ($item in $Selected) {
        Write-Host ""
        Write-Host "=== 安装 $($item.Role) -> $($item.Name) ===" -ForegroundColor White

        $zipPath = if (-not [string]::IsNullOrWhiteSpace($LocalDir)) {
            $localZip = Join-Path $LocalDir $item.Zip
            if (-not (Test-Path -LiteralPath $localZip)) {
                throw "本地目录中未找到：$localZip"
            }
            $localZip
        } else {
            $dlZip = Join-Path $TempDir $item.Zip
            $url = Get-ReleaseDownloadUrl $item.Zip
            Write-Host "  [下载] $url" -ForegroundColor Cyan
            Invoke-WebRequest -Uri $url -OutFile $dlZip -UseBasicParsing
            $dlZip
        }

        if ((-not $SkipVerify) -and $ExpectedHashes.ContainsKey($item.Zip)) {
            $actual = (Get-FileHash -LiteralPath $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
            if ($actual -ne $ExpectedHashes[$item.Zip]) {
                throw "$($item.Zip) SHA-256 校验失败！期望 $($ExpectedHashes[$item.Zip])，实际 $actual"
            }
            Write-Host "  [校验] SHA-256 通过 ($($actual.Substring(0, 12))...)" -ForegroundColor Green
        }

        $installedPath = Extract-AddonFolder -ZipPath $zipPath -DestAddonsDir $AddonsDir -ExpectedFolderName $item.AddonFolder
        $verifyMdl = Join-Path $installedPath $item.TargetMdl
        if (-not (Test-Path -LiteralPath $verifyMdl)) {
            throw "解压后未找到预期目标模型：$verifyMdl"
        }
        Write-Host "  [完成] 已安装至：$installedPath" -ForegroundColor Green
    }

    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host "  全部所选美化包安装完成！请重新启动 Garry's Mod 生效。" -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Green
} finally {
    if (Test-Path -LiteralPath $TempDir) {
        Remove-Item -LiteralPath $TempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
