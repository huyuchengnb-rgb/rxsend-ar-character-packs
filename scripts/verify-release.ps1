#Requires -Version 5.1
<#
.SYNOPSIS
    校验 RXSend / MIO AR 机器人美化包在架发布压缩包的完整性和零冲突状态。
.DESCRIPTION
    核对本地目录中的在架四个美化包 ZIP 与 SHA256SUMS.txt，检查归档完整性、addon.json、
    目标模型文件组（.mdl/.vvd/.dx90.vtx/.dx80.vtx/.phy）以及跨包路径冲突。
    （注：旧版 Gemini 娘 AR 雷暴次品包 gemini-ar-thunder-bodyform.zip 已下架，仅作残留提示。）
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Dir "D:\Downloads\ar-packs"
#>

[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Dir = ".",

    [string]$SumsFile = "",

    [switch]$SkipHash
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression.FileSystem

$ExpectedPacks = @(
    @{ Zip = "deepseek-ar-range.zip";     TargetMdl = "models/rx_mio/lapupu/andersonrobotics/falcon_range.mdl";   Label = "AR 急袭 · DeepSeek 大肥鱼" },
    @{ Zip = "gpt-ar-assault.zip";        TargetMdl = "models/rx_mio/lapupu/andersonrobotics/falcon_assault.mdl"; Label = "AR 突击 · GPT 娘" },
    @{ Zip = "claude-ar-deadshot-v4.zip"; TargetMdl = "models/rx_mio/lapupu/andersonrobotics/falcon_elite.mdl";   Label = "AR 死射 · Claude 娘" },
    @{ Zip = "gemini-ar-thunder-v4.zip";  TargetMdl = "models/rx_mio/lapupu/andersonrobotics/falcon_heavy.mdl";   Label = "AR 雷暴 · Gemini 娘（V4）" }
)

$DeprecatedZips = @(
    @{ Zip = "gemini-ar-thunder-bodyform.zip"; Label = "AR 雷暴 · 旧 Gemini 娘（次品 · 已下架）" }
)

$RequiredExts = @(".mdl", ".vvd", ".dx90.vtx", ".dx80.vtx", ".phy")

$ResolvedDir = (Resolve-Path -LiteralPath $Dir).Path
if ([string]::IsNullOrWhiteSpace($SumsFile)) {
    $SumsFile = Join-Path $ResolvedDir "SHA256SUMS.txt"
}

foreach ($dep in $DeprecatedZips) {
    $depPath = Join-Path $ResolvedDir $dep.Zip
    if (Test-Path -LiteralPath $depPath) {
        Write-Host "[WARN] 检测到已下架次品包：$($dep.Zip) ($($dep.Label))，建议删除，勿继续分发或安装。" -ForegroundColor Yellow
    }
}

$ExpectedHashes = @{}
if (-not $SkipHash) {
    if (-not (Test-Path -LiteralPath $SumsFile)) {
        Write-Error "未找到校验清单文件：$SumsFile（如需跳过哈希核对，可附加 -SkipHash）"
        exit 1
    }
    foreach ($line in (Get-Content -LiteralPath $SumsFile -Encoding UTF8)) {
        if ($line -match '^\s*([0-9a-fA-F]{64})\s+\*?(.+?)\s*$') {
            $ExpectedHashes[$matches[2].Trim()] = $matches[1].ToLowerInvariant()
        }
    }
    Write-Host "[INFO] 已读取校验清单：$SumsFile（共 $($ExpectedHashes.Count) 条记录）" -ForegroundColor Cyan
}

$HasError = $false
$PathOwners = @{}

foreach ($pack in $ExpectedPacks) {
    $zipPath = Join-Path $ResolvedDir $pack.Zip
    Write-Host ""
    Write-Host "=== 检查 $($pack.Label) ($($pack.Zip)) ===" -ForegroundColor White

    if (-not (Test-Path -LiteralPath $zipPath)) {
        Write-Host "  [FAIL] 缺少文件：$zipPath" -ForegroundColor Red
        $HasError = $true
        continue
    }

    if (-not $SkipHash) {
        if (-not $ExpectedHashes.ContainsKey($pack.Zip)) {
            Write-Host "  [FAIL] SHA256SUMS.txt 中缺少 $($pack.Zip) 的记录" -ForegroundColor Red
            $HasError = $true
        } else {
            $actualHash = (Get-FileHash -LiteralPath $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
            if ($actualHash -ne $ExpectedHashes[$pack.Zip]) {
                Write-Host "  [FAIL] SHA-256 不匹配！" -ForegroundColor Red
                Write-Host "         期望：$($ExpectedHashes[$pack.Zip])" -ForegroundColor Red
                Write-Host "         实际：$actualHash" -ForegroundColor Red
                $HasError = $true
            } else {
                Write-Host "  [OK]   SHA-256 校验通过 ($($actualHash.Substring(0, 12))...)" -ForegroundColor Green
            }
        }
    }

    $zip = $null
    try {
        $zip = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
        $files = @($zip.Entries | Where-Object { $_.FullName -notmatch '/$' })

        $addonRoots = @(
            $files | ForEach-Object {
                $norm = $_.FullName.Replace('\', '/')
                $parts = $norm -split '/'
                if ($parts.Length -ge 2 -and ($parts[1] -eq 'models' -or $parts[1] -eq 'materials' -or $parts[1] -eq 'addon.json')) {
                    $parts[0]
                }
            } | Sort-Object -Unique
        )

        if ($addonRoots.Count -ne 1) {
            Write-Host "  [FAIL] 期望恰好 1 个 addon 根目录，实际检测到 $($addonRoots.Count) 个：$($addonRoots -join ', ')" -ForegroundColor Red
            $HasError = $true
            continue
        }

        $rootName = $addonRoots[0]
        $prefix = "$rootName/"
        $relSet = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)

        foreach ($entry in $files) {
            $norm = $entry.FullName.Replace('\', '/')
            if ($norm.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
                $rel = $norm.Substring($prefix.Length)
                [void]$relSet.Add($rel)

                if ($rel.StartsWith("models/", [System.StringComparison]::OrdinalIgnoreCase) -or
                    $rel.StartsWith("materials/", [System.StringComparison]::OrdinalIgnoreCase) -or
                    $rel.StartsWith("sound/", [System.StringComparison]::OrdinalIgnoreCase)) {
                    $key = $rel.ToLowerInvariant()
                    if (-not $PathOwners.ContainsKey($key)) {
                        $PathOwners[$key] = New-Object System.Collections.Generic.List[string]
                    }
                    $PathOwners[$key].Add($pack.Zip)
                }
            }
        }

        if (-not $relSet.Contains("addon.json")) {
            Write-Host "  [WARN] addon 目录内缺少 addon.json" -ForegroundColor Yellow
        }

        $targetBase = $pack.TargetMdl -replace '\.mdl$', ''
        $missingParts = @()
        foreach ($ext in $RequiredExts) {
            $reqPath = "$targetBase$ext"
            if (-not $relSet.Contains($reqPath)) {
                $missingParts += $reqPath
            }
        }

        if ($missingParts.Count -gt 0) {
            Write-Host "  [FAIL] 缺少目标模型配套文件：$($missingParts -join ', ')" -ForegroundColor Red
            $HasError = $true
        } else {
            $sizeMB = [Math]::Round((Get-Item -LiteralPath $zipPath).Length / 1MB, 2)
            Write-Host "  [OK]   目录结构完整 | Addon：$rootName | 文件数：$($files.Count) | 压缩大小：$sizeMB MB" -ForegroundColor Green
            Write-Host "  [OK]   目标模型文件组齐全：$($pack.TargetMdl)" -ForegroundColor Green
        }
    } catch {
        Write-Host "  [FAIL] 读取 ZIP 失败：$($_.Exception.Message)" -ForegroundColor Red
        $HasError = $true
    } finally {
        if ($null -ne $zip) { $zip.Dispose() }
    }
}

Write-Host ""
Write-Host "=== 跨包路径冲突检测 ===" -ForegroundColor White
$conflicts = @($PathOwners.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 })
if ($conflicts.Count -gt 0) {
    foreach ($c in $conflicts) {
        Write-Host "  [FAIL] 路径冲突：$($c.Key) <- $($c.Value -join ', ')" -ForegroundColor Red
    }
    $HasError = $true
} else {
    Write-Host "  [OK]   跨包零路径冲突（共检查 $($PathOwners.Count) 个 models/materials 文件）" -ForegroundColor Green
}

Write-Host ""
if ($HasError) {
    Write-Host "校验未通过，请查看上方 [FAIL] 项。" -ForegroundColor Red
    exit 1
}

Write-Host "全部在架发布包校验通过！" -ForegroundColor Green
exit 0
