# Mod kodunun icine gomulu (dil dosyasinda olmayan) bazi metinleri Turkcelestirir:
# esya aciklamalari, uyari mesajlari vb. (20 mod, ~220 metin).
# Jar'lar degisir: her biri once 'jar-metin-yedek' klasorune yedeklenir. Oyun KAPALI olmali.
# Yalnizca surumu degismemis jar'larda calisir (ozet uyusmazsa o metin atlanir).
# Geri almak icin: jar_metin_yama.ps1 -GeriAl
param([string]$Minecraft = "$env:APPDATA\.minecraft", [switch]$GeriAl)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path
$mods = Join-Path $Minecraft 'mods'
$yedek = Join-Path $Minecraft 'jar-metin-yedek'
$utf8 = New-Object Text.UTF8Encoding($false)

if ($GeriAl) {
    if (-not (Test-Path $yedek)) { 'Yedek yok, geri alinacak bir sey yok.'; return }
    foreach ($f in Get-ChildItem $yedek -Filter *.jar) {
        try { Copy-Item $f.FullName (Join-Path $mods $f.Name) -Force; "Geri alindi: $($f.Name)" }
        catch { "ATLANDI (dosya kullanimda?): $($f.Name)" }
    }
    return
}

if (-not $env:SOULREND_TEST -and (Get-Process javaw, java -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like 'Minecraft*' })) {
    throw 'Minecraft acik. Once oyunu kapatin.'
}
$java = Get-ChildItem (Join-Path $Minecraft 'runtime') -Recurse -Filter java.exe -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $java) { $k = Get-Command java -ErrorAction SilentlyContinue; if ($k) { $java = $k } }
if (-not $java) { throw 'Java bulunamadi.' }
$javaYol = if ($java.FullName) { $java.FullName } else { $java.Source }

$liste = Get-Content (Join-Path $repo 'patches\sinif.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$gecici = Join-Path $env:TEMP 'soulrend_jar_yama'
New-Item -ItemType Directory -Force $gecici | Out-Null
$toplam = 0
foreach ($p in $liste.PSObject.Properties) {
    $jar = Join-Path $mods $p.Name
    if (-not (Test-Path -LiteralPath $jar)) { "Yok, atlandi: $($p.Name)"; continue }
    $harita = Join-Path $gecici ($p.Name + '.tsv')
    $satir = foreach ($o in $p.Value) { $o[0] + "`t#" + $o[1] + "`t" + $o[2] }
    [IO.File]::WriteAllText($harita, (($satir -join "`n") + "`n"), $utf8)
    $cikis = Join-Path $gecici $p.Name
    if (Test-Path -LiteralPath $cikis) { Remove-Item -LiteralPath $cikis }
    $sonuc = & $javaYol -cp (Join-Path $repo 'arac') Yama $jar $cikis $harita
    $n = [int](($sonuc | Select-Object -Last 1) -replace '\D', '')
    if ($n -le 0) { Remove-Item -LiteralPath $cikis -ErrorAction SilentlyContinue; "Degisecek metin yok (zaten Turkce veya surum farkli): $($p.Name)"; continue }
    New-Item -ItemType Directory -Force $yedek | Out-Null
    $y = Join-Path $yedek $p.Name
    if (-not (Test-Path -LiteralPath $y)) { Copy-Item -LiteralPath $jar $y }
    try { Copy-Item -LiteralPath $cikis $jar -Force } catch { throw "Yazilamadi (dosya kullanimda?): $($p.Name)" }
    "$($p.Name): $n metin"
    $toplam += $n
}
Remove-Item $gecici -Recurse -Force -ErrorAction SilentlyContinue
"Bitti. Degisen metin: $toplam. Geri almak icin: jar_metin_yama.ps1 -GeriAl"
