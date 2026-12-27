# Soulrend v8.6 Türkçe Yama

Minecraft **1.20.1 / Forge** üzerindeki **Soulrend v8.6** modpaketi (Soulland) için ücretsiz, gayriresmî Türkçe yama.

Kapsam: eşya, yaratık, yetenek ve etki adları; ırk ve sınıf metinleri; yetenek ağacı; görev kitabı (FTB Quests); ana menü yazıları.
Özel isimler, mod ve müzik adları ile Katana, Sai gibi silah türleri bilerek aynen bırakıldı.

## Hızlı kurulum (Windows)

1. Soulrend v8.6 modpaketini kurun, oyunu **bir kez açıp kapatın**.
2. Bu depoyu indirin: yeşil **Code** düğmesi → **Download ZIP**, ardından zip'i bir klasöre çıkarın.
3. **`kur.bat`** dosyasına çift tıklayın.
4. Oyunu açın. Dil Türkçe seçili gelir.

## Komutlar (PowerShell)

Komutları deponun klasöründe çalıştırın.

İndirme (git varsa):

```powershell
git clone https://github.com/SudeP/mc-soulland-tr-yama.git
```

Önce deneme yapmak (hiçbir dosya yazılmaz):

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -DryRun
```

Kurulum:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Oyun başka bir klasördeyse:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -MinecraftDir "D:\Oyunlar\Soulrend"
```

TLauncher kullanıyorsanız ve oyun her açılışta İngilizceye dönüyorsa (önce TLauncher'ı kapatın):

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -FixTLauncher
```

Yamayı kaldırıp eski haline dönmek:

```powershell
powershell -ExecutionPolicy Bypass -File .\uninstall.ps1
```

Güncelleme:

```powershell
git pull
```

ardından kurulum komutunu yeniden çalıştırın.

## Betik ne yapar?

| Adım | Yer (`.minecraft` içinde) | İşlem |
|---|---|---|
| Kaynak paketi | `resourcepacks\Soulrend_Turkce_Yama.zip` | `lang\resourcepack` klasöründen oluşturulur |
| Soulrend dil dosyaları | `config\paxi\resourcepacks\soulrend_lang` | `tr_tr.json` dosyaları kopyalanır |
| Datapack, görev, menü | `config\paxi\datapacks`, `config\ftbquests`, `config\fancymenu` | sizdeki dosyalarda yalnızca ilgili metinler değiştirilir |
| Mod içi metinler | `config\paxi\datapacks\soulrend_tr_override` | sizdeki mod jar'larından okunup Türkçesi üretilir; jar'lar değişmez |
| Ayar | `options.txt` | dil `tr_tr` yapılır, paket etkinleştirilir |

Değişen her dosyanın ilk hali `.minecraft\soulland-tr-backup` klasörüne yedeklenir.
Modpaketi güncellendikten sonra eski yedeği silin, yoksa kaldırma işlemi eski sürümün dosyalarını geri getirir.

## Sorun giderme

- **Hâlâ İngilizce:** Oyunda *Seçenekler → Dil → Türkçe*, *Kaynak Paketleri*nde `Soulrend_Turkce_Yama` etkin olmalı.
- **Irk/sınıf açıklamaları İngilizce:** Bunlar datapack metnidir; oyunu tamamen kapatıp açın.
- **"uyuşmayan" sayısı sıfır değil:** Modpaketi sürümünüz farklıdır ya da dosyalar elle değiştirilmiştir. O metinler atlanır, dosyalar bozulmaz.

Hatalı ya da eksik çeviri görürseniz ekran görüntüsüyle bir [issue](https://github.com/SudeP/mc-soulland-tr-yama/issues) açın.

## Hak ve sorumluluk

Gayriresmî bir hayran çalışmasıdır; Mojang, Microsoft, modpaketi ya da mod geliştiricileriyle bağlantısı yoktur.
Özgün metinlerin ve adların hakları sahiplerine aittir. Depo mod dosyası ve modpaketi dosyası dağıtmaz, yalnızca Türkçe karşılıkları içerir.
Betikler ve çeviri katkıları [LICENSE](LICENSE) (Apache 2.0) altındadır.
