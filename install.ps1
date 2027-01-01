<#
  Soulrend v8.6 Türkçe yama - kurulum
  Örnek:  .\install.ps1                 (varsayılan .minecraft klasörü)
          .\install.ps1 -DryRun         (hiçbir şey yazmadan dener)
          .\install.ps1 -MinecraftDir "D:\Oyunlar\Soulrend"
          .\install.ps1 -FixTLauncher   (TLauncher'ın dili İngilizceye çevirmesini kapatır)
#>
param(
  [string]$MinecraftDir = (Join-Path $env:APPDATA '.minecraft'),
  [switch]$DryRun,
  [switch]$FixTLauncher,
  [switch]$Force
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$repo = $PSScriptRoot
$utf8 = New-Object Text.UTF8Encoding($false)

if (-not (Test-Path -LiteralPath $MinecraftDir)) { throw "Minecraft klasörü bulunamadı: $MinecraftDir  (-MinecraftDir ile belirtin)" }
$mc = (Resolve-Path -LiteralPath $MinecraftDir).Path.TrimEnd('\')
if (-not (Test-Path -LiteralPath "$mc\config\paxi")) { throw "$mc içinde config\paxi yok. Önce Soulrend v8.6 modpaketini kurup oyunu bir kez açın." }
if (-not $Force -and -not $DryRun -and (Get-Process javaw -ErrorAction SilentlyContinue)) { throw "Java (javaw) çalışıyor. Oyunu kapatın ya da -Force kullanın." }

$backup = "$mc\soulland-tr-backup"
$created = "$backup\created.txt"

# Her yazmadan önce: var olan dosyanın ilk halini yedekle, yeni dosyayı listeye ekle.
function Save-Target([string]$rel) {
  $target = "$mc\$rel"
  $copy = "$backup\files\$rel"
  if (Test-Path -LiteralPath $copy) { return }
  if (Test-Path -LiteralPath $created) { if ([IO.File]::ReadAllLines($created) -contains $rel) { return } }
  if (Test-Path -LiteralPath $target) {
    [void][IO.Directory]::CreateDirectory((Split-Path $copy))
    [IO.File]::Copy($target, $copy)
  } else {
    [void][IO.Directory]::CreateDirectory($backup)
    [IO.File]::AppendAllText($created, "$rel`r`n", $utf8)
  }
}
function Write-Target([string]$rel, [string]$text) {
  if ($DryRun) { return }
  Save-Target $rel
  $target = "$mc\$rel"
  [void][IO.Directory]::CreateDirectory((Split-Path $target))
  [IO.File]::WriteAllText($target, $text, $utf8)
}

$sha = [Security.Cryptography.SHA1]::Create()
function Get-Hash12([string]$s) {
  -join ($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($s))[0..5] | ForEach-Object { $_.ToString('x2') })
}
$jsonToken = [regex]'"(?:\\.|[^"\\])*"'
$txtToken = [regex]'(?m)(?<=^[ \t]*[^=\n]+ = )[^\r\n]*'

# Yama: [sıra no, İngilizce metnin özeti, Türkçe metin]. Yalnızca özet tutarsa değiştirilir.
$script:done = 0; $script:already = 0; $script:mismatch = 0
function Edit-Text([string]$name, [string]$text, $ops) {
  $re = if ($name.EndsWith('.txt')) { $txtToken } else { $jsonToken }
  $found = $re.Matches($text)
  $sb = New-Object Text.StringBuilder
  $pos = 0
  foreach ($op in $ops) {
    $i = [int]$op[0]
    if ($i -ge $found.Count) { $script:mismatch++; continue }
    $m = $found[$i]
    if ($m.Value -ceq $op[2]) { $script:already++; continue }
    if ((Get-Hash12 $m.Value) -ne $op[1]) { $script:mismatch++; continue }
    [void]$sb.Append($text, $pos, $m.Index - $pos).Append([string]$op[2])
    $pos = $m.Index + $m.Length
    $script:done++
  }
  [void]$sb.Append($text, $pos, $text.Length - $pos)
  $sb.ToString()
}
function Read-Json([string]$path) { [IO.File]::ReadAllText($path, $utf8) | ConvertFrom-Json }

# Mod jar'ından bir dosyanın metnini okur (jar'lar değiştirilmez); yoksa $null
$script:jarCache = @{}
function Get-JarText([string]$jar, [string]$entry) {
  if (-not $script:jarCache.ContainsKey($jar)) {
    $p = "$mc\mods\$jar"
    $script:jarCache[$jar] = if (Test-Path -LiteralPath $p) { [IO.Compression.ZipFile]::OpenRead($p) } else { $null }
  }
  $z = $script:jarCache[$jar]
  $e = if ($z) { $z.GetEntry($entry) }
  if (-not $e) { return $null }
  $r = New-Object IO.StreamReader($e.Open(), $utf8)
  $t = $r.ReadToEnd(); $r.Dispose(); $t
}
$gomulu = Read-Json "$repo\patches\gomulu.json"
$script:gomMissing = 0

Write-Host "Hedef: $mc"
if ($DryRun) { Write-Host "DENEME modu: hiçbir dosya yazılmayacak." -ForegroundColor Yellow }

# 1) Kaynak paketi (zip, yollar "/" ile)
Write-Host "1/5 Kaynak paketi (kitaplar dahil)..."
$zipRel = 'resourcepacks\Soulrend_Turkce_Yama.zip'
if (-not $DryRun) {
  Save-Target $zipRel
  [void][IO.Directory]::CreateDirectory("$mc\resourcepacks")
  $src = (Resolve-Path -LiteralPath "$repo\lang\resourcepack").Path
  $stream = [IO.File]::Open("$mc\$zipRel", [IO.FileMode]::Create)
  $zip = New-Object IO.Compression.ZipArchive($stream, [IO.Compression.ZipArchiveMode]::Create)
  foreach ($f in Get-ChildItem -LiteralPath $src -Recurse -File) {
    $entry = $f.FullName.Substring($src.Length + 1).Replace('\', '/')
    [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $entry)
  }
  # Patchouli kitapları ve benzeri: modun kendi dosyasından Türkçe üretilir (paketin içine)
  foreach ($p in $gomulu.PSObject.Properties) {
    if ($p.Value.dest -ne 'rp') { continue }
    $text = Get-JarText $p.Value.jar $p.Value.src
    if ($null -eq $text) { $script:gomMissing++; continue }
    $e = $zip.CreateEntry($p.Name)
    $w = New-Object IO.StreamWriter($e.Open(), $utf8)
    $w.Write((Edit-Text $p.Value.src $text $p.Value.ops)); $w.Dispose()
  }
  $zip.Dispose(); $stream.Dispose()
}

# 2) Paxi üzerindeki soulrend_lang çevirileri
Write-Host "2/5 Soulrend dil dosyaları..."
$ov = (Resolve-Path -LiteralPath "$repo\lang\override").Path
foreach ($f in Get-ChildItem -LiteralPath $ov -Recurse -File) {
  $rel = 'config\paxi\resourcepacks\soulrend_lang\' + $f.FullName.Substring($ov.Length + 1)
  Write-Target $rel ([IO.File]::ReadAllText($f.FullName, $utf8))
}

# 3) Datapack, görev kitabı ve menü metinleri (sizdeki dosyalar yerinde yamalanır)
Write-Host "3/5 Datapack, görev ve menü metinleri..."
$missing = 0
foreach ($p in (Read-Json "$repo\patches\config.json").PSObject.Properties) {
  $rel = $p.Name.Replace('/', '\')
  $path = "$mc\$rel"
  if (-not (Test-Path -LiteralPath $path)) { $missing++; continue }
  $text = [IO.File]::ReadAllText($path, $utf8)
  $new = Edit-Text $p.Name $text $p.Value
  if ($new -cne $text) { Write-Target $rel $new }
}

# 4) Mod jar'larından üretilen çeviri datapack'i (jar'lar değiştirilmez)
Write-Host "4/5 Mod içi metinler..."
$jars = @{}
$noJar = @{}
$override = 'config\paxi\datapacks\soulrend_tr_override'
# Eski sürümlerin bozuk Simply Swords dosyalarını temizle (artık soulrend_tr_gomulu içinde)
if (-not $DryRun) { foreach ($d in 'advancements','renderable_codex') { $old = "$mc\$override\data\simplyswords\$d"; if (Test-Path -LiteralPath $old) { Remove-Item -LiteralPath $old -Recurse -Force } } }
foreach ($p in (Read-Json "$repo\patches\jar.json").PSObject.Properties) {
  $jarName = $p.Value.jar
  if (-not $jars.ContainsKey($jarName)) {
    $jarPath = "$mc\mods\$jarName"
    $jars[$jarName] = if (Test-Path -LiteralPath $jarPath) { [IO.Compression.ZipFile]::OpenRead($jarPath) } else { $null }
  }
  $z = $jars[$jarName]
  $entry = if ($z) { $z.GetEntry($p.Name) }
  if (-not $entry) { $noJar[$jarName] = 1; continue }
  $reader = New-Object IO.StreamReader($entry.Open(), $utf8)
  $text = $reader.ReadToEnd(); $reader.Dispose()
  Write-Target "$override\$($p.Name.Replace('/', '\'))" (Edit-Text $p.Name $text $p.Value.ops)
}
foreach ($z in $jars.Values) { if ($z) { $z.Dispose() } }
Write-Target "$override\pack.mcmeta" ([IO.File]::ReadAllText("$repo\patches\override.pack.mcmeta", $utf8))

# 4b) Gömülü mod metinleri (advancement, boss adları, kitap makroları): ayrı datapack
Write-Host "4b) Gömülü mod metinleri..."
$gdp = 'config\paxi\datapacks\soulrend_tr_gomulu'
foreach ($p in $gomulu.PSObject.Properties) {
  if ($p.Value.dest -ne 'dp') { continue }
  $text = Get-JarText $p.Value.jar $p.Value.src
  if ($null -eq $text) { $script:gomMissing++; continue }
  Write-Target "$gdp\$($p.Name.Replace('/', '\'))" (Edit-Text $p.Value.src $text $p.Value.ops)
}
Write-Target "$gdp\pack.mcmeta" '{"pack":{"pack_format":15,"description":"Soulrend Turkce: gomulu metin cevirileri"}}'
foreach ($z in $script:jarCache.Values) { if ($z) { $z.Dispose() } }
if ($script:gomMissing) { Write-Warning "Gömülü metinlerde $script:gomMissing dosya bulunamadı (mod sürümü farklı olabilir)." }

# 5) Oyun ayarları
Write-Host "5/5 options.txt..."
$optPath = "$mc\options.txt"
if (Test-Path -LiteralPath $optPath) {
  $lines = [IO.File]::ReadAllLines($optPath, $utf8)
  for ($i = 0; $i -lt $lines.Length; $i++) {
    if ($lines[$i].StartsWith('lang:')) { $lines[$i] = 'lang:tr_tr' }
    if ($lines[$i].StartsWith('resourcePacks:') -and -not $lines[$i].Contains('file/Soulrend_Turkce_Yama.zip')) {
      $sep = if ($lines[$i].EndsWith('[]')) { '' } else { ',' }
      $lines[$i] = $lines[$i].Substring(0, $lines[$i].Length - 1) + $sep + '"file/Soulrend_Turkce_Yama.zip"]'
    }
  }
  Write-Target 'options.txt' (($lines -join "`r`n") + "`r`n")
} else {
  Write-Warning "options.txt yok. Oyunu bir kez açıp kapatın, sonra betiği yeniden çalıştırın."
}

if ($FixTLauncher) {
  $tl = Join-Path $env:APPDATA '.tlauncher\tlauncher-2.0.properties'
  if (Test-Path -LiteralPath $tl) {
    $t = [IO.File]::ReadAllText($tl)
    if ($t -match '(?m)^minecraft\.language=true' -and -not $DryRun) {
      Copy-Item -LiteralPath $tl "$tl.soulland-yedek" -Force
      [IO.File]::WriteAllText($tl, ($t -replace '(?m)^minecraft\.language=true', 'minecraft.language=false'), $utf8)
    }
    Write-Host "TLauncher dil ayarı kapatıldı."
  } else { Write-Warning "TLauncher ayar dosyası bulunamadı." }
}

Write-Host ""
Write-Host "Bitti. Değiştirilen metin: $script:done  |  zaten Türkçe: $script:already  |  uyuşmayan: $script:mismatch  |  bulunamayan dosya: $missing" -ForegroundColor Green
if ($noJar.Count) { Write-Warning ("Şu mod dosyaları bulunamadı (sürüm farklı olabilir): " + ($noJar.Keys -join ', ')) }
if ($script:mismatch -or $missing) { Write-Warning "Bazı metinler atlandı: modpaketi sürümünüz v8.6'dan farklı ya da dosyalar elle değiştirilmiş olabilir." }
if (-not $DryRun) { Write-Host "Yedek: $backup  (geri almak için .\uninstall.ps1)" }
