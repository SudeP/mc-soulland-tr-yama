# Soulrend Türkçe yamayı geri alır: yedeklenen dosyaları döndürür, yamanın eklediklerini siler.
param([string]$MinecraftDir = (Join-Path $env:APPDATA '.minecraft'))
$ErrorActionPreference = 'Stop'
$mc = (Resolve-Path -LiteralPath $MinecraftDir).Path.TrimEnd('\')
$backup = "$mc\soulland-tr-backup"
if (-not (Test-Path -LiteralPath $backup)) { throw "Yedek bulunamadı: $backup" }
if (Get-Process javaw -ErrorAction SilentlyContinue) { throw "Java (javaw) çalışıyor. Önce oyunu kapatın." }

$created = "$backup\created.txt"
if (Test-Path -LiteralPath $created) {
  foreach ($rel in [IO.File]::ReadAllLines($created)) {
    if ($rel -and (Test-Path -LiteralPath "$mc\$rel")) { Remove-Item -LiteralPath "$mc\$rel" -Force }
  }
}
$files = "$backup\files"
if (Test-Path -LiteralPath $files) {
  $root = (Resolve-Path -LiteralPath $files).Path
  foreach ($f in Get-ChildItem -LiteralPath $root -Recurse -File) {
    [IO.File]::Copy($f.FullName, "$mc\$($f.FullName.Substring($root.Length + 1))", $true)
  }
}
Remove-Item -LiteralPath $backup -Recurse -Force
Write-Host "Yama kaldırıldı." -ForegroundColor Green
