<#
  İsteğe bağlı: çakışan tuşları yeniden dağıtır. Yalnızca patches\keybinds.txt içindeki tuşlara dokunur.
  .\tuslar.ps1           uygular
  .\tuslar.ps1 -GeriAl   o tuşları önceki haline döndürür
#>
param(
  [string]$MinecraftDir = (Join-Path $env:APPDATA '.minecraft'),
  [switch]$GeriAl,
  [switch]$Force
)
$ErrorActionPreference = 'Stop'
$utf8 = New-Object Text.UTF8Encoding($false)
$options = Join-Path $MinecraftDir 'options.txt'
$backup = Join-Path $MinecraftDir 'options.txt.tus-yedek'
if (-not (Test-Path -LiteralPath $options)) { throw "options.txt bulunamadı: $options  (oyunu bir kez açıp kapatın)" }
if (-not $Force -and (Get-Process javaw -ErrorAction SilentlyContinue)) { throw "Java (javaw) çalışıyor. Oyun açıkken yapılan değişiklik kaybolur; önce kapatın." }

if ($GeriAl) {
  if (-not (Test-Path -LiteralPath $backup)) { throw "Tuş yedeği yok: $backup" }
  $source = $backup
} else {
  $source = Join-Path $PSScriptRoot 'patches\keybinds.txt'
  if (-not (Test-Path -LiteralPath $backup)) { Copy-Item -LiteralPath $options $backup }
}

$wanted = @{}
foreach ($line in [IO.File]::ReadAllLines((Resolve-Path -LiteralPath $source).Path, $utf8)) {
  if ($line.StartsWith('key_')) { $wanted[$line.Substring(0, $line.IndexOf(':'))] = $line }
}
# Geri alırken yalnızca bu betiğin değiştirdiği tuşlar döner; diğer ayarlarınız kalır.
$names = [IO.File]::ReadAllLines((Join-Path $PSScriptRoot 'patches\keybinds.txt'), $utf8) |
  Where-Object { $_.StartsWith('key_') } | ForEach-Object { $_.Substring(0, $_.IndexOf(':')) }

$count = 0; $skipped = 0
$lines = [IO.File]::ReadAllLines((Resolve-Path -LiteralPath $options).Path, $utf8)
for ($i = 0; $i -lt $lines.Length; $i++) {
  $sep = $lines[$i].IndexOf(':')
  if ($sep -lt 0) { continue }
  $name = $lines[$i].Substring(0, $sep)
  if ($names -ccontains $name) {
    if ($wanted.ContainsKey($name)) { $lines[$i] = $wanted[$name]; $count++ } else { $skipped++ }
  }
}
[IO.File]::WriteAllText((Resolve-Path -LiteralPath $options).Path, (($lines -join "`r`n") + "`r`n"), $utf8)
if ($GeriAl) { Remove-Item -LiteralPath $backup }
Write-Host "Ayarlanan tuş: $count / $($names.Count)" -ForegroundColor Green
if ($count -lt $names.Count) { Write-Warning "Bazı tuşlar options.txt içinde yok. Oyunu bir kez açıp kapatın, sonra yeniden çalıştırın." }
