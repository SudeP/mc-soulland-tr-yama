# Cift Create surgulu kapiya sag tiklayinca olusan cokmeyi giderir.
# Neden: Epic Fight sag tikta blogu "sahte dunya"da deniyor; o dunya blok degisikligini
# kaydetmedigi icin iki kapi birbirini sonsuz kez aciyor. Bu betik o denemeyi atlatir.
# Oyun KAPALI olmali.  Geri almak icin: kapi_duzeltme.ps1 -GeriAl
param([string]$Minecraft = "$env:APPDATA\.minecraft", [switch]$GeriAl)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$ad = 'epic-fight-20.14.17-mc1.20.1-forge.jar'
$jar = Join-Path $Minecraft "mods\$ad"
$yedek = Join-Path $Minecraft "epicfight-yedek\$ad"
$girdi = 'yesman/epicfight/client/events/engine/ControlEngine$Events.class'

if (-not (Test-Path $jar)) { throw "Bulunamadi: $jar" }
try { [IO.File]::Open($jar, 'Open', 'ReadWrite', 'None').Close() }
catch { throw 'Dosya kullanimda. Once oyunu kapatin.' }

if ($GeriAl) {
    if (-not (Test-Path $yedek)) { throw 'Yedek yok, geri alinacak bir sey yok.' }
    Copy-Item $yedek $jar -Force
    'Eski haline getirildi.'; return
}

$zip = [IO.Compression.ZipFile]::OpenRead($jar)
$ms = New-Object IO.MemoryStream
$s = $zip.GetEntry($girdi).Open(); $s.CopyTo($ms); $s.Close(); $zip.Dispose()
$b = $ms.ToArray()

$latin = [Text.Encoding]::GetEncoding(28591)
$metin = $latin.GetString($b)
function Get-Konum([byte[]]$desen) {
    $d = $latin.GetString($desen)
    $i = $metin.IndexOf($d, [StringComparison]::Ordinal)
    if ($i -ge 0 -and $metin.IndexOf($d, $i + 1, [StringComparison]::Ordinal) -ge 0) { throw 'Desen birden fazla bulundu; degistirilmedi.' }
    $i
}
if ((Get-Konum (0xB6,0x01,0x63,0x57,0x04,0x00,0x9A,0x01,0x22)) -ge 0) { 'Duzeltme zaten uygulanmis.'; return }
$i = Get-Konum (0xB6,0x01,0x63,0xB6,0x01,0x2A,0x9A,0x01,0x22)
if ($i -lt 0) { throw 'Beklenen kod bulunamadi (farkli Epic Fight surumu olabilir); degistirilmedi.' }
$b[$i+3] = 0x57; $b[$i+4] = 0x04; $b[$i+5] = 0x00

New-Item -ItemType Directory -Force (Split-Path $yedek) | Out-Null
if (-not (Test-Path $yedek)) { Copy-Item $jar $yedek }

# Jar bastan yazilir (.NET'in "Update" modu Java'nin okuyamadigi basliklar uretebiliyor).
$gecici = "$jar.yeni"
if (Test-Path $gecici) { Remove-Item $gecici }
$eski = [IO.Compression.ZipFile]::OpenRead($jar)
$yeni = [IO.Compression.ZipFile]::Open($gecici, 'Create')
try {
    foreach ($e in $eski.Entries) {
        $n = $yeni.CreateEntry($e.FullName)
        $n.LastWriteTime = $e.LastWriteTime
        if ($e.FullName.EndsWith('/')) { continue }
        $cikis = $n.Open()
        if ($e.FullName -ceq $girdi) { $cikis.Write($b, 0, $b.Length) }
        else { $giris = $e.Open(); $giris.CopyTo($cikis); $giris.Close() }
        $cikis.Close()
    }
} finally { $yeni.Dispose(); $eski.Dispose() }
Move-Item $gecici $jar -Force
'Duzeltme uygulandi. Oyunu acabilirsiniz.'
