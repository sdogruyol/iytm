<div align="center">

<img src="assets/icon.png" width="96" alt="">

# iytm

### Windows ve Ubuntu (Linux) için resmi olmayan YouTube Music uygulaması.<br>İçinde tarayıcı yok, %100 iyi.

**Google girişi yok, hesap yok. Beğenileriniz, çalma listeleriniz ve dinleme geçmişiniz bilgisayarınızda kalır.**

Electron veya WebView içermeyen, yerel (native) masaüstü uygulaması; [iyi](https://iyi.dev) diliyle yazılmıştır.

[English](README.md) · **Türkçe**

[Ubuntu / Linux Kurulumu](#ubuntu--linux-hızlı-kurulum) · [Windows Kurulumu](#windows-kurulumu) · [Verileriniz](#giriş-yok-verileriniz-bilgisayarınızda-kalır) · [Özellikler](#özellikler) · [Kısayollar](#kısayollar) · [Resmi Olmayan Kullanım](#resmi-olmayan-kullanım)

<img src="docs/shots/dark-home.png" width="900" alt="iytm Ana Sayfası: tekrar dinlenecek şarkılar, beğenilenlerden seçkiler, sıra ve haftalık saatlik dinleme grafiği">

</div>

## Ubuntu / Linux (Hızlı Kurulum)

### Tek komutla otomatik kurulum ve çalıştırma

```bash
./install.sh
```

`install.sh` betiği otomatik olarak şunları yapar:
1. Gerekli sistem kütüphanelerini (`X11`, `Cairo`, `FreeType`, `HarfBuzz`, `ALSA`) kontrol eder ve `~/.local/lib/iytm-deps` altında yerel bağlayıcı (linker) sembolik bağlantılarını kurar (sistemde çalışma zamanı kütüphaneleri mevcutsa `sudo` gerektirmez).
2. `iyi` (`0.22.0`) derleyicisi kurulu değilse otomatik olarak `~/.local/bin/iyi` konumuna kurar.
3. Uygulamayı `--release` modunda `~/.local/bin/iytm` olarak derler.
4. Ubuntu uygulama menüsünde **iytm** olarak görünmesi için uygulama simgesini ve `.desktop` başlatıcısını kurar.

Hemen başlatmak için (henüz derlenmediyse otomatik derleyip açar):

```bash
./run.sh
```

Veya `make` ile:

```bash
make install   # ~/.local/bin/iytm konumuna derle ve kur + masaüstü kısayolu ekle
make run       # iytm'yi başlat
make test      # ses, demuxer, decoder ve arayüz testlerini çalıştır
```

<details>
<summary><b>Sistem paketleri (temiz bir Ubuntu kurulumunda eksik kütüphane çıkarsa)</b></summary>

```bash
sudo apt update && sudo apt install -y curl build-essential libx11-dev libcairo2-dev libfreetype-dev libharfbuzz-dev libasound2-dev zenity
```

</details>

<details>
<summary><b>Ubuntu'da güncelleme ve kaldırma</b></summary>

- **Güncelleme:** Güncel dosyaları çektikten sonra `./install.sh` komutunu yeniden çalıştırın. `~/iytm` altındaki kütüphaneniz korunur.
- **Kaldırma:** `./install.sh --uninstall` komutunu çalıştırın (`~/.local/bin/iytm` ve masaüstü başlatıcısını siler). Kütüphanenizi ve önbelleğe alınmış kapakları da silmek isterseniz `~/iytm` klasörünü silebilirsiniz.

</details>

### Ubuntu / Linux için eklenenler

- **Ubuntu / Linux yerel desteği:** WASAPI yerine `ALSA` (PipeWire/PulseAudio uyumlu) ses çıkışı, `zenity` tabanlı dosya seçici ve X11 `WM_CLASS` (`iytm`) pencere kimliği.
- **Otomatik kurulum:** Derleme, kurulum ve masaüstü başlatıcısı için `install.sh`, `run.sh` ve `Makefile`.
- **Arayüz düzeltmesi:** Yeni çalma listesi / yeniden adlandırma penceresindeki (`NameDialog`) metin kutusu yüksekliği düzeltildi.

## Windows Kurulumu

<a href="https://github.com/sdogruyol/iytm/releases/latest/download/iytm.exe"><img src="assets/get.svg" width="330" alt="Windows için iytm.exe indir"></a>

<sub>64-bit Windows 10 ve 11 için. Windows ilk açılışta uyarı gösterebilir: <a href="#windows-kurulumu">ne yapmalı?</a></sub>

1. **[iytm.exe](https://github.com/sdogruyol/iytm/releases/latest/download/iytm.exe)** dosyasını indirin ve açın. Tek dosya uygulamanın tamamıdır.
2. **Windows mavi bir uyarı mı gösteriyor?** **Ek bilgi**'ye, ardından **Yine de çalıştır**'a tıklayın. Yalnızca ilk açılışta sorar.
3. **Hepsi bu kadar.** Bir şarkı yazın, `Enter`'a basın ve çalın. iytm artık Başlat menünüzdedir.

<img src="docs/shots/run-anyway.svg" width="820" alt="Windows uyarısı: 1. Ek bilgi'ye tıklayın, 2. Açılan Yine de çalıştır düğmesine basın">

Windows bu uyarıyı henüz tanımadığı uygulamalar için gösterir: iytm yenidir ve exe dosyası imzalı değildir.
Bu durum Windows'un zararlı bir şey bulduğu anlamına gelmez. Yalnızca bu sayfadan indirdiğiniz exe için onaylayın.

<details>
<summary><b>Tarayıcı dosyayı bekletiyorsa</b></summary>

`Ctrl` `J` tarayıcının indirilenler listesini açar; oradan dosyayı saklamasını söyleyin. Edge'de **⋯**,
**Sakla**, **Daha fazla göster**, **Yine de sakla** adımlarını izleyebilirsiniz.

</details>

<details>
<summary><b>"Yine de çalıştır" seçeneği yoksa</b></summary>

Windows 11'de Akıllı Uygulama Denetimi (Smart App Control) açık demektir; bu ayar imzasız uygulamalara
[hiçbir istisna tanımadan](https://support.microsoft.com/windows/smart-app-control-faq-285ea03d-fa88-4d56-882e-6698afdb7003)
izin vermez. Bu ayar açıkken iytm çalışmaz.

</details>

<details>
<summary><b>Açmadan önce dosyayı doğrulayın</b></summary>

GitHub her sürümü doğrudan bu sayfadaki koddan derler ve exe'nin SHA-256 özetini yanında paylaşır:
[iytm.exe.sha256](https://github.com/sdogruyol/iytm/releases/latest/download/iytm.exe.sha256). İndirdiğiniz dosyanın özetini görmek için:

```powershell
(Get-FileHash "$HOME\Downloads\iytm.exe").Hash.ToLower()
```

</details>

<details>
<summary><b>Güncelleme, taşıma veya kaldırma (Windows)</b></summary>

**Güncelleme:** iytm'yi kapatın ve yeni exe'yi eskisinin yerine koyun. Kütüphaneniz korunur. Yeni bir exe olduğu için Windows bir kez daha onay isteyebilir.

**Taşıma:** exe'yi istediğiniz klasöre taşıyın ve oradan bir kez açın. Başlat menüsü kısayolu kendini günceller.

**Kaldırma:** exe dosyasını, Başlat menüsündeki iytm kısayolunu, `%APPDATA%\iytm` (kütüphaneniz) ve
`%LOCALAPPDATA%\iytm` (kapaklar) klasörlerini silin. Dışa aktardığınız çalma listeleri `Music\iytm` altındadır.

</details>

## Giriş yok, verileriniz bilgisayarınızda kalır

iytm kim olduğunuzu bilmeden çalışır. Google girişi yoktur, hesap açmanız gerekmez ve arkasında kendi sunucusu bulunmaz.

| Kim neyi görür | Ne |
|---|---|
| **Yalnızca bilgisayarınız** | Beğenileriniz, çalma listeleriniz, dinleme geçmişiniz, geçmiş aramalarınız ve ayarlarınız. Hepsi tek bir dosyada tutulur: Ubuntu'da `~/iytm/library.json`, Windows'ta `%APPDATA%\iytm\library.json` |
| **YouTube** | Hesapsız herhangi bir ziyaretçinin gönderdikleri: aradığınız, açtığınız ve çaldığınız içerikler, IP adresiniz, uygulama dili ve sistem bölgeniz. iytm her açılışta yeni bir ziyaretçi gibidir |
| **Cloudflare veya Google** | YouTube sunucularının adreslerini sorguladığınız (DNS over HTTPS) |
| **Başka biri** | Hiçbir şey. iytm istatistik veya çökme raporu göndermez |

Arama kutusuna yazarken dışarıya hiçbir şey gönderilmez; öneriler yalnızca kendi geçmiş aramalarınızdan gelir.

Bulut eşitlemesi yoktur, bu nedenle ara sıra yedek alın: Ayarlar'daki **Yedekle…** seçeneği tüm verilerinizi tek bir dosyaya kaydeder.

## Özellikler

### 🎤 Şarkıyla birlikte akan sözler

- **Şarkıyı satır satır takip eder**, o an söylenen satır vurgulanır.
- **Bir yeri mi kaçırdınız?** Satıra tıklayın, şarkı oradan devam etsin.
- **Tek tıkla tüm sözleri kopyalayın.**
- **Başka pencerede de takip edin:** Söylenen satır [ada](#ada) üzerinde de görünür (Windows).

<img src="docs/shots/dark-lyrics.png" width="820" alt="Çalan şarkının sözleri, söylenen satır beyaz renkle vurgulanmış">

### 📋 Hesapsız çalma listeleri

- **Bilgisayarınızda yaşar.** İstediğiniz kadar çalma listesi oluşturun, iytm'nin her yerinden şarkı ekleyin.
- **YouTube Music veya YouTube'dan içe aktarın.** Çalma listesinin bağlantısını arama kutusuna yapıştırıp `Enter`'a basın. Liste herkese açık veya liste dışı olduğu sürece tüm şarkıları gelir.
- **M3U olarak dışa aktarın.** Bir çalma listesi veya beğendiğiniz şarkılar, her şarkının adı, sanatçısı ve bağlantısını içeren sade bir dosyaya dönüşür.
- **Sürükle ve bırak.** Şarkıları listeye taşıyın, şarkıları ve çalma listelerini sıralayın.
- **Bulduklarınızı saklayın.** Sırayı veya aramada çıkan bir listeyi kendi listeniz olarak kaydedin.
- **Beğeniler de sizin.** `Ctrl` `L` ile çalan şarkı beğenilenlerinize eklenir ve bilgisayarınızda saklanır.

<img src="docs/shots/light-playlist.png" width="820" alt="Açık temada bir çalma listesi ve yanında çalma sırası">

### 🔎 Her zaman dinleyecek bir şey

- **Tek arama kutusu** ile şarkı, sanatçı, albüm ve çalma listesi arayın. Kaydırdıkça yeni sonuçlar gelir; yazarken geçmiş aramalarınız önerilir.
- **Bir sanatçının tüm eserleri:** Önce popüler şarkıları, ardından tüm şarkıları, albümleri, teklileri ve EP'leri.
- **Zevkinize göre Ana Sayfa.** Son dinledikleriniz, sanatçılarınıza özel miksler, beğenilerinizden ve listelerinizden seçkiler. İlk gün ise YouTube Music'in kendi miksleri, hitleri ve yeni çıkanları gösterilir.
- **Herhangi bir şarkıdan radyo başlatın.** Sıra benzer müziklerle dolar.
- **Otomatik oynatma.** Sıra bittiğinde benzer şarkılarla devam eder.
- **Şarkıya sağ tıklayın:** Sıradaki olarak çalın, sıraya ekleyin, sanatçısına veya albümüne gidin ya da bağlantısını kopyalayın.

### 🎧 Kesintisiz müzik

- **Hızlı başlar.** Tıkladıktan yaklaşık 1,5 saniye sonra ilk ses gelir; şarkının geri kalanı çalarken inmeye devam eder.
- **Aralarda sessizlik yok.** Şarkılar boşluksuz (gapless) geçer veya 2 ila 12 saniye arasında yumuşak geçiş (crossfade) yapar.
- **Ses seviyesi sıçramaları yok.** Yüksek sesli şarkılar diğerlerinin seviyesine dengelenir.
- **Kulaklığınızı takip eder.** Takıp çıkardığınızda şarkı yeni ses çıkışından devam eder.
- **Bağlantı kopmasını bekler** ve internet geldiğinde şarkının kaldığı yerden devam eder.
- **Kaldığınız yerden açılır.** Bir hafta sonra açsanız bile aynı sıra, şarkının aynı saniyesinden devam eder.
- **Sıra sizin.** Sürükleyip sıralayın, karıştırın, tümünü veya tek bir şarkıyı tekrarlayın.

<a id="ada"></a>

### 🏝️ Pencerelerinizin üstünde bir ada *(Windows)*

Başka bir pencerede çalışırken yeni bir şarkı başladığında ne çaldığını görmek için Ayarlar'dan adayı açabilirsiniz. Ekranın üstünde küçük bir kapsül olarak durur; üzerine geldiğinizde açılır ve kapak, söylenen söz satırı, konum, düğmeler ve beğeni kalbi görünür. Odak çalmaz ve tam ekran bir uygulama varken gizlenir.

<p align="center">
<img src="docs/shots/island-closed.png" width="300" alt="Ada kapalı: kapak ve şarkı adını gösteren küçük kapsül"><br><br>
<img src="docs/shots/island-open.png" width="420" alt="Ada açık: kapak, şarkı, söylenen satır, konum ve kontrol düğmeleri">
</p>

### 🪟 Masaüstü deneyimi

- **Açık ve koyu tema**; pencere çalan şarkının kapağından hafif bir renk tonu alır.
- **İngilizce ve Türkçe**, anında geçiş yapılabilir.
- **Windows'ta ek olarak:** Medya tuşları başka pencerelerdeyken de çalışır; Hızlı Ayarlar ve kilit ekranındaki Windows medya kartı kapak, düğmeler ve sürüklenebilir zaman çubuğuyla görünür.

### 📊 Dinleme geçmişiniz diskinizde

- **Son yedi gününüz:** Saat saat ne kadar dakika müzik dinlediğiniz.
- **Son 200 şarkı:** Geri dönmek veya temizlemek için dinleme geçmişi.
- **Tek yedek dosyası:** Beğeniler, çalma listeleri, geçmiş ve ayarlar. Geri yüklerken eksikleri ekler veya mevcutların üzerine yazar.
- **Kendi yedeğini tutar.** Her açılışta kütüphanenin bir kopyasını alır; dosya bozulursa o kopyaya döner ve sizi bilgilendirir.

### 🪶 Hafif ve tarayıcısız

- **Electron yok, WebView yok.**
- **Açılışta ~30 MB bellek**, üç saatlik müzikten sonra ~47 MB.
- **Oynatırken tek çekirdeğin %2'sinin altında** işlemci kullanımı. Küçültüldüğünde çizim yapmaz.
- **%100 iyi.** Pencereyi [kilim](https://github.com/Tuntii/kilim) çizer; şarkıları açan ve çözen kod da [iyi](https://iyi.dev) ile yazılmıştır. Opus çözücüsü tüm şarkı boyunca `libopus`'tan en fazla `0.0000004` sapma gösterir.

<sub>Görsellerdeki şarkılar, sanatçılar ve sözler örnek olarak uydurulmuştur.</sub>

## Kısayollar

| Kısayol | İşlev |
|---|---|
| `Space` veya `Ctrl` `P` | Oynat / Duraklat |
| `Ctrl` `N` / `Ctrl` `B` | Sonraki / Önceki şarkı |
| `Ctrl` `↑` / `Ctrl` `↓` | Sesi artır / azalt |
| `Ctrl` `M` | Sesi kapat (Mute) |
| `Ctrl` `L` | Çalan şarkıyı beğen |
| `Ctrl` `R` | Tekrar: kapalı, tümü, tek şarkı |
| `Ctrl` `F` | Arama kutusuna odaklan |
| `Ctrl` `Enter` | Seçili şarkıyı çal |

Bir şarkıya sağ tıklayarak diğer seçeneklere ulaşabilirsiniz: sıradaki olarak çal, radyo başlat, sanatçıya veya albüme git, bağlantıyı kopyala, **İndir (Opus)**.

## Resmi Olmayan Kullanım

iytm kişisel bir projedir; YouTube veya Google tarafından yapılmamıştır ve onaylanmamıştır. Şarkıları YouTube Music'in kendi uygulamalarının kullandığı belgelenmemiş InnerTube API'si üzerinden alır. YouTube bu API'yi istediği zaman değiştirebilir ve iytm güncellenene kadar şarkılar çalmayabilir. Bu API'yi çağırmak YouTube'un hizmet şartlarıyla çelişebilir.

<details>
<summary><b>Küçük notlar</b></summary>

- Ses, YouTube'un Premium olmadan sunduğu yaklaşık 128 kbps Opus akışıdır.
- Bir şarkının ne kadar hızlı başlayacağı internet bağlantınıza bağlıdır.
- Her şarkının sözü yoktur. Bazılarında zaman bilgisi bulunmaz; bunlar bütün olarak gösterilir ve akmaz.
- İçe aktarılan çalma listesi bir kopyadır; orijinal listedeki sonraki değişiklikler gelmez. Gizli listeler giriş yapılmadan okunamaz.
- Bir sanatçının en fazla 500 şarkısı okunur; geçmiş ise çalınan son 200 şarkıyı tutar.
- Müzik videosu olan şarkılarda kapak olarak videodan bir kare kullanılır.
- Ara sıra YouTube şarkının yalnızca ilk dakikasını verir. iytm o dakika çalarken tekrar ister; devamı alınamazsa sıradaki şarkıya geçer.
- Kütüphane her değişiklikte ve şarkı çalarken 5 saniyede bir kaydedilir. Dosya bozulursa iytm son açılıştaki yedeğe döner ve bunu bildirir.

</details>

## Geliştirme

Ubuntu / Linux üzerinde derlemek ve testleri çalıştırmak için:

```bash
./install.sh
make test
```

Windows üzerinde [iyi](https://iyi.dev) 0.22.0 ve Visual C++ Build Tools gerekir:

```powershell
iyi run iytm.iyi
```

Mimarisi, çalışma mantığı, dosya yapısı ve testler için [docs/development.md](docs/development.md) dosyasına bakabilirsiniz.

Arayüz görünümü `kilim`'in yazarı [Tuntii](https://github.com/Tuntii) tarafından tasarlanmıştır.

## Lisans

[Apache 2.0](LICENSE). Uygulama ayrıca `kilim`, bir yazı tipi, `libopus` tabloları ve bazı matematik fonksiyonları içerir; bunların lisansları [THIRD-PARTY.txt](THIRD-PARTY.txt) dosyasındadır.
