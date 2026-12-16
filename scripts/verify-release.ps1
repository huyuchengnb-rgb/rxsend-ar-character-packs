#Requires -Version 5.1
# 下载选中的 ZIP 和同版 SHA256SUMS.txt 后运行。默认检查全部四包。
[CmdletBinding()]
param(
    [Parameter(Position = 0)][string]$Dir = '.',
    [string]$SumsFile = '',
    [switch]$SkipHash,
    [string[]]$Packs = @('all')
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$shared = Join-Path $PSScriptRoot 'pack-tools.ps1'
if (-not (Test-Path -LiteralPath $shared -PathType Leaf)) {
    throw '缺少 pack-tools.ps1，请解压完整的 scripts 文件夹。下载地址 https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/archive/refs/heads/main.zip'
}
. $shared
$Dir = (Resolve-Path -LiteralPath $Dir).Path
$ids = @(($Packs -join ',') -split '[,\s]+' | Where-Object { $_ } | Select-Object -Unique)
if (-not $ids.Count) { throw '请选择至少一个包。' }
foreach ($id in $ids) {
    if ($id -ne 'all' -and $id -notin $ActiveCatalog.Id) { throw "未知角色：$id" }
}
if (-not $SumsFile) { $SumsFile = Join-Path $Dir 'SHA256SUMS.txt' }
$hashes = $null
if ($SkipHash) { Write-Warning '仅检查目录和路径，已跳过 SHA-256。' }
else { $hashes = Read-PackHashes $SumsFile }
if ($ids -contains 'all' -or $ids -contains 'claude') { Select-ClaudeArchive '' $Dir $hashes }
$owners = @{}
foreach ($pack in $ActiveCatalog) {
    if ($ids -contains 'all' -or $ids -contains $pack.Id) {
        Read-PackArchive -Pack $pack -ZipPath (Join-Path $Dir $pack.Zip) -Hashes $hashes -Owners $owners
    }
}
if (Test-Path -LiteralPath (Join-Path $Dir 'gemini-ar-thunder-bodyform.zip')) {
    Write-Warning '检测到已下架的旧雷暴 ZIP，请与当前版本分开放置。'
}
Write-Host "已检查 $($owners.Count) 条模型及材质路径，所选包之间无重复。"
