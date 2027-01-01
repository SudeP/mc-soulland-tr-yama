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
| Gömülü mod metinleri | `config\paxi\datapacks\soulrend_tr_gomulu` ve kaynak paketi | advancement, boss adları, Origins ipuçları ve 4 Patchouli kitabı (Apotheosis, Iron's, Samurai, Simply Swords) sizdeki mod jar'larından Türkçeleştirilir |
| Ayar | `options.txt` | dil `tr_tr` yapılır, paket etkinleştirilir |

Değişen her dosyanın ilk hali `.minecraft\soulland-tr-backup` klasörüne yedeklenir.
Modpaketi güncellendikten sonra eski yedeği silin, yoksa kaldırma işlemi eski sürümün dosyalarını geri getirir.

## Tuş çakışmalarını düzeltme (isteğe bağlı)

Modpaketinde bazı tuşlar çakışıyor, ırk yeteneklerinin ilk iki tuşu da atanmamış geliyor. Oyunu kapatıp çalıştırın:

```powershell
powershell -ExecutionPolicy Bypass -File .\tuslar.ps1
```

Geri almak için:

```powershell
powershell -ExecutionPolicy Bypass -File .\tuslar.ps1 -GeriAl
```

Tuş adları Türkçe Q klavyeye göredir:

| İşlev | Yeni tuş |
|---|---|
| Irk yeteneği 1 / 2 / 3 | R / " (1'in solundaki) / * (0'ın sağındaki) |
| Büyü çarkı | Caps Lock |
| Yakınlaştırma | Ş |
| Serbest bakış | F4 |
| Yoldaş çağır / yoldaş ekranı | H / F9 |
| Soulsweapons özel yeteneği / ay ışığı | ı / G |
| Cataclysm miğfer yeteneği | , (virgül) |
| Kilitlenme eklemi değiştir | F6 |
| Ansiklopedi | F8 |
| Görev arayüzü / görev eylemleri / bildirim temizle | Home / Insert / Delete |
| WingStance | Numpad 6 |

Orta tuş yalnızca kilitlenmeye bırakılır; zindan ayarları, Just Zoom ayarları, araç çubuğu kaydet/yükle ve gökyüzü hata ayıklama tuşları boşaltılır.
Elde tutulan silaha göre çalışan bazı tuşlar (Z X C B V, fare yan tuşları, 1 2 3) bilerek paylaşımlı bırakıldı.

## Çift kapıda çökme düzeltmesi (isteğe bağlı)

Yan yana duran iki Create sürgülü kapısına sağ tıklayınca oyun çökebiliyor. Bu çeviriden bağımsız bir modpaketi hatasıdır:
Epic Fight, sağ tık aynı zamanda savunma tuşu olduğunda kapıyı önce sahte bir dünyada dener, iki kapı da birbirini sonsuza kadar açmaya çalışır.

Oyunu kapatıp çalıştırın:

```powershell
powershell -ExecutionPolicy Bypass -File .\kapi_duzeltme.ps1
```

Geri almak için:

```powershell
powershell -ExecutionPolicy Bypass -File .\kapi_duzeltme.ps1 -GeriAl
```

Oyun başka bir klasördeyse sonuna `-Minecraft "D:\Oyunlar\Soulrend"` ekleyin.

- Diğer adımlardan farklı olarak bu betik bir mod dosyasını (`epic-fight-20.14.17-mc1.20.1-forge.jar`) değiştirir; yalnızca bu sürümde çalışır.
- İlk hali `.minecraft\epicfight-yedek` klasörüne yedeklenir. `uninstall.ps1` bu düzeltmeyi geri almaz.
- Epic Fight ayarlarındaki `key_conflict_resolve_scope` değeri `NONE` (modpaketinde öyle) ise davranış aynı kalır. Değiştirdiyseniz bu seçenek artık etkisiz olur.
- Ağda oynuyorsanız her bilgisayarda ayrı ayrı çalıştırın.

## Rapid Retreat çökmesi düzeltmesi (isteğe bağlı)

Ağda oynarken, diğer oyuncuda **Rapid Retreat** yeteneği (Epic Fight Dawn Day eklentisi) varsa oyun onu çizerken çökebiliyor.
Bu da çeviriden bağımsız bir mod hatasıdır. Betik yalnızca yeteneğin yeşil parıltısını kapatır; yetenek aynen çalışır.

Oyunu kapatıp çalıştırın:

```powershell
powershell -ExecutionPolicy Bypass -File .\efekt_duzeltme.ps1
```

Geri almak için:

```powershell
powershell -ExecutionPolicy Bypass -File .\efekt_duzeltme.ps1 -GeriAl
```

Oyun başka bir klasördeyse sonuna `-Minecraft "D:\Oyunlar\Soulrend"` ekleyin.

- Bu betik bir mod dosyasını (`EpicfightDawnDay-20.15.1.20.1.jar`) değiştirir; yalnızca bu sürümde çalışır.
- İlk hali `.minecraft\dawnday-yedek` klasörüne yedeklenir. `uninstall.ps1` bu düzeltmeyi geri almaz.
- Ağda oynuyorsanız her bilgisayarda ayrı ayrı çalıştırın.

## Sorun giderme

- **Hâlâ İngilizce:** Oyunda *Seçenekler → Dil → Türkçe*, *Kaynak Paketleri*nde `Soulrend_Turkce_Yama` etkin olmalı.
- **Irk/sınıf açıklamaları İngilizce:** Bunlar datapack metnidir; oyunu tamamen kapatıp açın.
- **"uyuşmayan" sayısı sıfır değil:** Modpaketi sürümünüz farklıdır ya da dosyalar elle değiştirilmiştir. O metinler atlanır, dosyalar bozulmaz.

Hatalı ya da eksik çeviri görürseniz ekran görüntüsüyle bir [issue](https://github.com/SudeP/mc-soulland-tr-yama/issues) açın.

## Hak ve sorumluluk

Gayriresmî bir hayran çalışmasıdır; Mojang, Microsoft, modpaketi ya da mod geliştiricileriyle bağlantısı yoktur.
Özgün metinlerin ve adların hakları sahiplerine aittir. Depo mod dosyası ve modpaketi dosyası dağıtmaz, yalnızca Türkçe karşılıkları içerir.
Betikler ve çeviri katkıları [LICENSE](LICENSE) (Apache 2.0) altındadır.

## İsteğe bağlı: mod kodundaki gömülü metinler (`jar_metin_yama.ps1`)

Bazı modlar metni dil dosyasına değil doğrudan Java koduna yazar (eşya açıklamaları, uyarı mesajları).
Bunlar dil paketiyle çevrilemez. Bu betik 20 modun kodundaki yaklaşık 220 metni Türkçeleştirir
(Dungeons and Combat, Endless Biomes, Dragon Radar, Soulrend Core/Origins, Traveloptics ve diğerleri).

**Bu betik mod jar dosyalarını değiştirir.** Her jar önce `.minecraft\jar-metin-yedek` klasörüne yedeklenir.
Yalnızca bu depodaki mod sürümleriyle çalışır; farklı sürümde o metin atlanır. Bilgisayarınızda Java gerekir
(Minecraft'ın kendi Java'sı otomatik bulunur). Oyunu kapatıp çalıştırın:

```powershell
powershell -ExecutionPolicy Bypass -File .\jar_metin_yama.ps1
```

Geri almak için:

```powershell
powershell -ExecutionPolicy Bypass -File .\jar_metin_yama.ps1 -GeriAl
```

Depoda yalnızca Türkçe metin ve İngilizce metnin kısa özeti (`patches\sinif.json`) bulunur; mod içeriği dağıtılmaz.
