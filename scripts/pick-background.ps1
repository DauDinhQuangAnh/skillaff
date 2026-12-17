# Pick a random background image and print its absolute path.
# Looks in backgrounds\<Category> first; if empty, falls back to backgrounds\chung; then to any image under backgrounds.
# Usage: pick-background.ps1 -Category thoi-trang|gia-dung|my-pham [-Exclude name.jpg]
param(
    [ValidateSet('thoi-trang', 'gia-dung', 'my-pham', 'chung', '')][string]$Category = '',
    [string[]]$Exclude = @()
)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$bgRoot = Join-Path (Split-Path -Parent $PSScriptRoot) 'backgrounds'
$ext = @('.jpg', '.jpeg', '.png', '.webp')
function Get-Images($dir, [switch]$Recurse) {
    if (-not (Test-Path -LiteralPath $dir)) { return @() }
    @(Get-ChildItem -LiteralPath $dir -File -Recurse:$Recurse |
        Where-Object { $ext -contains $_.Extension.ToLower() -and $Exclude -notcontains $_.Name })
}
$pool = @()
if ($Category) { $pool = Get-Images (Join-Path $bgRoot $Category) }
if ($pool.Count -eq 0) { $pool = Get-Images (Join-Path $bgRoot 'chung') }
if ($pool.Count -eq 0) { $pool = Get-Images $bgRoot -Recurse }
if ($pool.Count -eq 0) { Write-Error "No background images found under $bgRoot"; exit 1 }
($pool | Get-Random).FullName
