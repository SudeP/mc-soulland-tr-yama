# Rapid Retreat yetenegi olan oyuncu cizilirken olusan cokmeyi giderir.
# Neden: diger oyuncunun yetenek verisi bu bilgisayarda bos gelince parilti efekti cokuyor.
# Bu betik yalnizca o yesil pariltiyi kapatir; yetenek aynen calisir.
# Oyun KAPALI olmali.  Geri almak icin: efekt_duzeltme.ps1 -GeriAl
param([string]$Minecraft = "$env:APPDATA\.minecraft", [switch]$GeriAl)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$ad = 'EpicfightDawnDay-20.15.1.20.1.jar'
$jar = Join-Path $Minecraft "mods\$ad"
$yedek = Join-Path $Minecraft "dawnday-yedek\$ad"
$girdi = 'net/epicfight_dd/skill/passive/RapidRetreatSkill$1.class'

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
if ((Get-Konum (0xB4,0x00,0x1E,0x57,0x03,0x00,0x99,0x00,0x0F)) -ge 0) { 'Duzeltme zaten uygulanmis.'; return }
$i = Get-Konum (0xB4,0x00,0x1E,0xB8,0x00,0x2C,0x99,0x00,0x0F)
if ($i -lt 0) { throw 'Beklenen kod bulunamadi (farkli eklenti surumu olabilir); degistirilmedi.' }
$b[$i+3] = 0x57; $b[$i+4] = 0x03; $b[$i+5] = 0x00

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
