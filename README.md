# KarbonTakip — Kurumsal Karbon Emisyonu Beyan, Doğrulama ve SKDM Raporlama Sistemi

**Ders:** Sistem Analizi ve Tasarımı (Bilişim Sistemleri ve Teknolojileri Bölümü)  
**Öğretim Elemanı:** Tuncay Sevindik  
**Hazırlayan:** Yağız Eren Çırpılar — `2501022035` (Bireysel Ödev)  
**Teslim Tarihi:** 25.12.2026 (Ara Teslim: 18.12.2026)  
**Temel Kaynak:** Oya H. Yüregir, *Bilişimde Sistem Analizi ve Tasarımı* (2001)

---

## Sistemin Kısa Tanımı

**KarbonTakip**, Adana Organize Sanayi Bölgesi'nde AB'ye otomotiv yan sanayi parçası ihraç eden kurgusal **Anadolu Metal ve Kalıp Sanayi A.Ş. (AMK Sanayi)** firmasının 5 tesis biriminden aylık Kapsam 1, 2 ve 3 karbon emisyonu verilerini toplama, merkezi katsayılarla otomatik tCO₂e hesaplama, eşik aşımı uyarılı doğrulama/onay ve AB Sınırda Karbon Düzenleme Mekanizması (SKDM / CBAM) raporlama sürecini yöneten bilişim sistemidir.

- **Kullanıcı Rolleri (3):** Birim Veri Sorumlusu (`VERI_SORUMLUSU`), Doğrulama Uzmanı (`DOGRULAYICI`), Sürdürülebilirlik Yöneticisi (`YONETICI`)
- **Veri Modeli (6 Tablo, 3NF, M:N yok):** `TESIS_BIRIMI`, `KULLANICI`, `EMISYON_KATEGORISI`, `EMISYON_BEYANI`, `BEYAN_KALEMI`, `DOGRULAMA_KAYDI`
- **Onay / Durum Akışı:** `Taslak → Incelemede → Revizyon / Onaylandi / Reddedildi`
- **Google Stitch Arayüz Projesi:** [KarbonTakip Google Stitch Projesi](https://stitch.google.com/projects/7466160668506408373) (`E-01` – `E-06` ekran tasarımları ve `ekranlar/stitch/` kaynak kodları)

---

## Klasör Yapısı

```text
2501022035-karbon-takip/
├── README.md
├── rapor/
│   ├── sistem-tasarim-dosyasi.pdf       # Çizelge 7.1 yapısında ana teslim PDF raporu
│   └── sistem-tasarim-dosyasi.html      # Raporun kaynak HTML sürümü
├── diyagramlar/
│   ├── 01-gantt.mmd / .svg              # Proje takvimi (Gantt şeması)
│   ├── 02-ifad.mmd / .svg               # İş Fonksiyonları Ayrıştırma Diyagramı (3 düzey)
│   ├── 03-vad-baglam.mmd / .svg         # Veri Akış Diyagramı — Bağlam (0. düzey)
│   ├── 04-vad-duzey1.mmd / .svg         # Veri Akış Diyagramı — 1. düzey (dengeli)
│   ├── 05-er-diyagrami.mmd / .svg       # Varlık İlişki Diyagramı (6 varlık, 3NF)
│   ├── 06-akis-cizelgesi.mmd / .svg     # Kritik süreç akış çizelgesi (4 karar)
│   ├── 07-ekran-hiyerarsisi.mmd / .svg  # Ekran hiyerarşisi (E-01 – E-06)
│   ├── 08-uml-sinif.mmd / .svg          # UML Sınıf Diyagramı (Seçmeli)
│   ├── 09-sistem-mimarisi.svg           # İstemci–Sunucu Mimarisi (Seçmeli)
│   └── 10-karar-agaci.mmd / .svg        # Karar Ağacı — Kitap Şekil 7.6 (Seçmeli)
├── ekranlar/
│   ├── stitch-istemleri.md              # Ekran tanım kartları ve Google Stitch istemleri
│   ├── prototip-onizleme.html           # Tarayıcıda çalışan tıklanabilir web prototipi
│   ├── E-01-giris.png                   # Google Stitch ekran çıktısı (Giriş)
│   ├── E-02-ana-panel.png               # Google Stitch ekran çıktısı (Ana Panel)
│   ├── E-03-beyan-giris.png             # Google Stitch ekran çıktısı (Emisyon Beyan Girişi)
│   ├── E-04-dogrulama-onay.png          # Google Stitch ekran çıktısı (Doğrulama & Onay)
│   ├── E-05-skdm-rapor.png              # Google Stitch ekran çıktısı (SKDM Yönetici Raporu)
│   ├── E-06-tesis-katsayi.png           # Google Stitch ekran çıktısı (Tesis & Katsayı Yönetimi)
│   ├── stitch/                          # Google Stitch projesi etkileşimli 6 ekran + tasarım sistemi
│   │   └── index.html                   # 6 ekranlı Google Stitch web prototip başlatıcısı
└── veritabani/
    ├── 01-tablolar.sql                  # 3NF DDL (PK, FK, UNIQUE, CHECK)
    ├── 02-ornek-veri.sql                # Her tabloda ≥5 kayıt (toplam 45 kayıt)
    ├── 03-sorgular.sql                  # 4 iş ve rapor sorgusu (JOIN, GROUP BY, HAVING)
    └── veritabani_calistir.py           # Tek komutla kurulum, 4 sorgu ve 8 test doğrulama betiği
```

---

## Veritabanını Çalıştırma ve 8 Testi Doğrulama (SQLite / Python)

Ek kurulum gerektirmeden (Python 3 dahili `sqlite3` modülü ile) veritabanını sıfırdan kurmak, 4 rapor sorgusunu görmek ve 8 test senaryosunu (`T-01` – `T-08`) çalıştırmak için:

```bash
python veritabani/veritabani_calistir.py
```

Alternatif olarak `sqlite3` istemcisi yüklüyse doğrudan SQL dosyalarını çalıştırabilirsiniz:

```bash
sqlite3 karbontakip.db < veritabani/01-tablolar.sql
sqlite3 karbontakip.db < veritabani/02-ornek-veri.sql
sqlite3 -header -column karbontakip.db < veritabani/03-sorgular.sql
```

## Etkileşimli Ekran Prototiplerini Açma

- **Google Stitch 6 Ekranlı Web Prototipi (E-01 → E-06 tüm menüler ve düğmeler bağlı):** `ekranlar/stitch/index.html` dosyasını tarayıcıda açın.
- **Tek Sayfalık Çevrimdışı Prototip Önizleme:** `ekranlar/prototip-onizleme.html` dosyasını tarayıcıda açın.
