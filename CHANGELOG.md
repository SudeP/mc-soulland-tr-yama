# Sürüm geçmişi

## 1.7.2 - 2027-01-02
- jar_metin_yama: Dungeons and Combat için 549 eşya ipucu satırı daha (Lanetli Lamba vb. "Off-Hand Effect" metinleri).
- tuslar: Soulweapons özel yetenek tuşu, Traveler's Backpack envanter tuşuyla (I) çakışmasın diye Z tuşuna taşındı.

## 1.7.1 - 2027-01-02
- Kaşifin Pusulası (Explorer's Compass) yapı listesi: 680 yapı, yapı grubu ve boyut adı Türkçeleştirildi (soulrend_structures dil dosyası). Adlar, yapı kimliklerinden kelime sözlüğüyle üretildi.

## 1.7.0 - 2027-01-02
- Yeni (isteğe bağlı): jar_metin_yama.ps1 — 20 modun Java koduna gömülü ~220 metni (eşya açıklamaları, uyarı mesajları) Türkçeleştirir. Jar'ları yedekleyerek değiştirir, -GeriAl ile geri alınır.
- Apotheosis arayüzünde Quanta/Arcana -> Kuanta/Arkana (kitaplarla tutarlı).

## 1.6.1 - 2027-01-01
- Düzeltme: Simply Swords başarım ve codex dosyaları eski sürümlerde kelime kelime otomatik çeviriyle bozuk üretiliyordu; artık yalnızca düzgün çeviri (soulrend_tr_gomulu) kullanılıyor, eski bozuk dosyalar kurulumda temizleniyor.
- Ana menü "Abandon the Realms" -> "Diyarları Terk Et"; FTB Quests ödül tablosu başlığı Türkçeleştirildi.

## 1.6.0 - 2027-01-01
- Yetenek Ağacı (O tuşu) Türkçeleştirildi: yetenek açıklamaları, başlıklar ve sınır etiketleri (Soulrend skilltree datapack'i, 514 dosya). Etiketler hem yeteneklerde hem ağaç sınır tanımlarında birlikte değiştirildi.

## 1.5.1 - 2027-01-01
- Rebalance datapack'indeki 4 miniboss dosyasının (Honeyed Archer, Undead Knight, Fast Enderman, Withering Archer) adı da Türkçeleştirildi. Dosyalar yerinde yamalandığı için denge ayarları değişmez.

## 1.5.0 - 2027-01-01
- Gömülü mod metinleri Türkçeleştirildi: Simply Swords advancement'ları, Goblin ipuçları, Apotheosis ve Apotheotic Additions miniboss adları, Soulrend Past adları, Epicfied codex başlıkları, The Outer End ipuçları, Loot Journal temaları.
- Dört Patchouli kitabı Türkçeleştirildi (Apotheosis, Iron's Spellbooks, Samurai Dynasty, Simply Swords; yaklaşık 830 metin).
- Yeni dosya: `patches\gomulu.json`. Yalnızca Türkçe metinler ve İngilizce metnin özeti tutulur; kurulum betiği asıl dosyayı sizdeki mod jar'ından okur.

## 1.4.0 - 2026-12-29
- İsteğe bağlı `efekt_duzeltme.ps1`: Rapid Retreat yeteneği olan oyuncu çizilirken oluşan çökme giderildi.

## 1.3.0 - 2026-12-28
- İsteğe bağlı `kapi_duzeltme.ps1`: çift Create sürgülü kapısına sağ tıklayınca oluşan çökme giderildi.

## 1.2.0 - 2026-12-27
- İsteğe bağlı `tuslar.ps1`: çakışan tuşlar yeniden dağıtıldı, ırk yeteneklerine tuş atandı.

## 1.1.0 - 2026-12-27
Aşağıdaki aşamalar tek sürümde toplandı; ara halleri ayrıca saklanmadı.

**Bozuk ve eksik çeviriler**
- Eksik kalan satırlar dolduruldu.
- Kelime kelime değiştirilmiş, yarı İngilizce metinler baştan çevrildi.
- İngilizceyle aynı kalan metinler elden geçirildi.
- Karışmış renk kodları (`§`), kaybolan `%s` yer tutucuları ve harf hataları düzeltildi.

**Adlar ve terimler**
- Silah, eşya ve yetenek adları Türkçeleştirildi (ör. *Scourge Of The Sands* → *Kumların Belası*). Özel isimler korundu.

**Irk ve sınıf metinleri**
- Datapack içinde İngilizce kalan ırk, güç ve sınıf metinleri çevrildi.
- Irk anlamındaki "Köken" sözcüğü "Irk" yapıldı.

## 1.0.0 - 2026-12-27
İlk Türkçe yama:
- Mod dil dosyalarının Türkçesi (kaynak paketi) ve Soulrend'e özel `tr_tr.json` dosyaları.
- Görev kitabı (FTB Quests), yetenek ağacı, datapack ve ana menü metinleri.
- Mod jar'larına gömülü ırk ve güç metinleri için ayrı çeviri datapack'i.
- Kurulum ve kaldırma betikleri.
