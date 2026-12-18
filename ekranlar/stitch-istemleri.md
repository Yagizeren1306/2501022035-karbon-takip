# KarbonTakip — Ekran Tanım Kartları ve Google Stitch İstemleri

## Ortak Tasarım Dili (Tüm Ekranlarda Sabit)
- **Platform:** Masaüstü web uygulaması (1280×800), duyarlı (responsive) ızgara.
- **Renk Paleti:** Ana renk koyu petrol (`#0F4C5C`), vurgu zümrüt yeşili (`#0F766E`), uyarı kehribar (`#D97706`), eşik aşımı/hata kırmızı (`#DC2626`), zemin açık gri (`#F8FAFC`), kart yüzeyi beyaz (`#FFFFFF`).
- **Tipografi:** Inter / Segoe UI, net başlık hiyerarşisi, sade kurumsal ton.
- **Yerleşim:** Solda 220px sabit gezinme menüsü (rol bazlı menü öğeleri), üstte aktif ekran konumu (breadcrumb — Çizelge 7.10 kural 10) ve kullanıcı rol etiketi, ortada ana çalışma alanı.

---

## Ekran E-01: Giriş Ekranı (Tüm Roller)
- **Kullanıcı Rolü:** Birim Veri Sorumlusu, Doğrulama Uzmanı, Sürdürülebilirlik Yöneticisi
- **Amaç:** Yetkili kullanıcının kurumsal e-posta adresi ile sisteme güvenli giriş yapması ve rolüne göre panele yönlendirilmesi.
- **Veri Sözlüğü Alanları:** `KULLANICI.eposta`, `KULLANICI.aktif_mi`, `KULLANICI.rol`, `KULLANICI.ad_soyad`, `TESIS_BIRIMI.birim_adi`
- **Eylem Düğmeleri:** "Giriş Yap" (birincil), "Şifremi Unuttum" (ikincil) → Başarılı girişte `E-02` ekranına gider.

**Google Stitch İstemi (`E-01`):**
> Kurumsal Karbon Emisyonu Beyan ve SKDM Yönetim Sistemi (KarbonTakip), masaüstü web uygulaması, tüm roller.
> Ekran E-01 Giriş Ekranı. Ortalanmış beyaz giriş kartı, sol üstte "Anadolu Metal ve Kalıp Sanayi A.Ş. — KarbonTakip" logosu ve başlığı.
> Form alanları: Kurumsal E-posta (`eposta`) giriş kutusu, Parola giriş kutusu, "Beni Hatırla" onay kutusu.
> Düğmeler: "Giriş Yap" (birincil, koyu petrol yeşili `#0F4C5C`), "Şifremi Unuttum" (metin bağlantısı).
> Alt bilgi: "ISO 14064 & AB SKDM Uyumlu Emisyon Takip Platformu — Aktif olmayan kullanıcılar (`aktif_mi = 0`) giriş yapamaz."
> Sade, kurumsal, açık gri zemin (`#F8FAFC`), petrol yeşili ve zümrüt tonları.

---

## Ekran E-02: Ana Gösterge Paneli (Tüm Roller)
- **Kullanıcı Rolü:** Tüm Roller (rol bazlı hızlı eylemler)
- **Amaç:** Dönemlik karbon beyanlarının durumunu, toplam onaylı tCO₂e emisyonunu, yaklaşan son teslim tarihini ve eşik aşımı uyarılarını özetlemek.
- **Veri Sözlüğü Alanları:** `TESIS_BIRIMI.birim_kodu`, `TESIS_BIRIMI.birim_adi`, `EMISYON_BEYANI.donem_yil`, `EMISYON_BEYANI.donem_ay`, `EMISYON_BEYANI.durum`, `EMISYON_BEYANI.son_teslim_tarihi`, `BEYAN_KALEMI.hesaplanan_tco2`, `BEYAN_KALEMI.esik_asimi_var`, `DOGRULAMA_KAYDI.karar`
- **Eylem Düğmeleri:** "Yeni Beyan Girişi" (`E-03`), "İnceleme Kuyruğu" (`E-04`), "SKDM Raporları" (`E-05`), "Katsayı Yönetimi" (`E-06`).

**Google Stitch İstemi (`E-02`):**
> KarbonTakip masaüstü web uygulaması, tüm roller.
> Ekran E-02 Ana Gösterge Paneli. Solda 220px koyu petrol (`#0F4C5C`) gezinme menüsü (Ana Panel, Beyan Girişi, Doğrulama Kuyruğu, SKDM Raporları, Tesis ve Katsayılar). Üstte kullanıcı adı (`ad_soyad`), rol etiketi (`rol`) ve aktif dönem bilgisi (`2026-11`).
> Üst satırda 4 özet KPI kartı: "Onaylı Toplam Emisyon (434,13 tCO2e)", "İnceleme Bekleyen Beyan (1)", "Revizyon Gereken Beyan (1)", "Eşik Aşımı Uyarısı (3 Kalem)".
> Alt kısımda "Son Dönemlik Beyanlar" tablosu: `birim_kodu`, `birim_adi`, `donem_yil/donem_ay`, `durum` (renkli rozet), `son_teslim_tarihi`, toplam `hesaplanan_tco2`, işlem bağlantısı.
> Sade, kurumsal, petrol yeşili (`#0F4C5C`) ve zümrüt (`#0F766E`) tonlar.

---

## Ekran E-03: Dönemlik Beyan ve Kalem Girişi (Birim Veri Sorumlusu)
- **Kullanıcı Rolü:** Birim Veri Sorumlusu (`VERI_SORUMLUSU`)
- **Amaç:** Tesis birimi adına yeni dönemlik beyan açmak, enerji/yakıt tüketim kalemlerini ve kanıt belge numaralarını girerek otomatik tCO₂e hesaplatmak ve doğrulamaya göndermek.
- **Veri Sözlüğü Alanları:** `TESIS_BIRIMI.birim_adi`, `EMISYON_BEYANI.donem_yil`, `EMISYON_BEYANI.donem_ay`, `EMISYON_BEYANI.son_teslim_tarihi`, `EMISYON_BEYANI.durum`, `EMISYON_KATEGORISI.kapsam_kodu`, `EMISYON_KATEGORISI.kategori_adi`, `EMISYON_KATEGORISI.olcu_birimi`, `EMISYON_KATEGORISI.emisyon_katsayisi`, `EMISYON_KATEGORISI.dogrulama_esigi_tco2`, `BEYAN_KALEMI.tuketim_miktari`, `BEYAN_KALEMI.hesaplanan_tco2`, `BEYAN_KALEMI.kanit_belge_no`, `BEYAN_KALEMI.esik_asimi_var`
- **Eylem Düğmeleri:** "Kalem Ekle" (ikincil), "Taslak Kaydet" (ikincil), "Doğrulamaya Gönder" (birincil) → `E-02` ekranına döner.

**Google Stitch İstemi (`E-03`):**
> KarbonTakip masaüstü web uygulaması, Birim Veri Sorumlusu rolü.
> Ekran E-03 Dönemlik Beyan ve Kalem Girişi. Solda sabit menü, üstte breadcrumb "Ana Panel > Beyan Girişi".
> Üst bilgi kartında salt okunur `birim_adi` ("Döküm ve Metal İşleme Tesisi"), `donem_yil` (2026) ve `donem_ay` (11) seçicisi, `son_teslim_tarihi` ("05.12.2026") ve `durum` rozeti ("Taslak").
> Kalem ekleme formu: `kategori_adi` açılır listesi (seçilince `kapsam_kodu`, `olcu_birimi`, `emisyon_katsayisi` ve `dogrulama_esigi_tco2` salt okunur gösterilsin), `tuketim_miktari` sayısal alanı, `kanit_belge_no` zorunlu metin alanı (ör. `DGZ-2026-11-0052`), otomatik hesaplanan salt okunur `hesaplanan_tco2` kutusu ve eşik aşımı varsa kırmızı uyarı bandı (`esik_asimi_var`).
> Alt kısımda eklenen kalemler tablosu ve toplam tCO2e satırı.
> Düğmeler: "Kalem Ekle", "Taslak Kaydet", "Doğrulamaya Gönder" (birincil `#0F766E`). Sade, kurumsal, petrol yeşili tonlar.

---

## Ekran E-04: Beyan Doğrulama ve Onay Ekranı (Doğrulama Uzmanı)
- **Kullanıcı Rolü:** Doğrulama Uzmanı (`DOGRULAYICI`)
- **Amaç:** İnceleme bekleyen beyanları, kanıt belge numaralarını ve eşik aşımı uyarılarını kontrol edip gerekçeli onay, revizyon veya red kararı kaydetmek.
- **Veri Sözlüğü Alanları:** `EMISYON_BEYANI.beyan_id`, `TESIS_BIRIMI.birim_adi`, `KULLANICI.ad_soyad`, `EMISYON_BEYANI.donem_yil`, `EMISYON_BEYANI.donem_ay`, `EMISYON_BEYANI.gonderim_tarihi`, `EMISYON_BEYANI.son_teslim_tarihi`, `BEYAN_KALEMI.tuketim_miktari`, `BEYAN_KALEMI.hesaplanan_tco2`, `BEYAN_KALEMI.kanit_belge_no`, `BEYAN_KALEMI.esik_asimi_var`, `DOGRULAMA_KAYDI.karar`, `DOGRULAMA_KAYDI.aciklama`, `DOGRULAMA_KAYDI.islem_tarihi`
- **Eylem Düğmeleri:** "Onayla" (yeşil `#0F766E`), "Revizyona İade Et" (kehribar `#D97706`), "Reddet" (kırmızı `#DC2626`).

**Google Stitch İstemi (`E-04`):**
> KarbonTakip masaüstü web uygulaması, Doğrulama Uzmanı rolü.
> Ekran E-04 Beyan Doğrulama ve Onay. İki sütunlu düzen: Sol sütunda (%30) inceleme bekleyen ve revizyondaki beyanlar listesi (`beyan_id`, `birim_adi`, dönem, gecikme ve eşik aşımı rozeti). Sağ sütunda (%70) seçili beyanın detay paneli (`ad_soyad`, `gonderim_tarihi`, `son_teslim_tarihi`), tüketim kalemleri tablosu (`kapsam_kodu`, `kategori_adi`, `tuketim_miktari`, `hesaplanan_tco2`, `kanit_belge_no`, kırmızı "Eşik Aşımı" etiketi) ve önceki doğrulama geçmişi (`DOGRULAMA_KAYDI`).
> Alt kısımda karar formu: `karar` seçimi (`Onaylandi` / `Revizyon` / `Reddedildi`), zorunlu `aciklama` metin kutusu ve eylem düğmeleri: "Onayla" (yeşil), "Revizyona İade Et" (kehribar), "Reddet" (kırmızı). Sade, kurumsal, petrol yeşili tonlar.

---

## Ekran E-05: SKDM Özet ve Hedef Sapma Rapor Ekranı (Sürdürülebilirlik Yöneticisi)
- **Kullanıcı Rolü:** Sürdürülebilirlik Yöneticisi (`YONETICI`)
- **Amaç:** Onaylı beyanlardan tesis ve kapsam bazlı SKDM özet raporu ile aylık karbon hedefini aşan istisna tesisleri tablo ve çubuk grafikle görüntülemek.
- **Veri Sözlüğü Alanları:** `TESIS_BIRIMI.birim_kodu`, `TESIS_BIRIMI.birim_adi`, `TESIS_BIRIMI.yillik_hedef_tco2`, `EMISYON_KATEGORISI.kapsam_kodu`, `EMISYON_BEYANI.donem_yil`, `EMISYON_BEYANI.donem_ay`, `BEYAN_KALEMI.hesaplanan_tco2`
- **Eylem Düğmeleri:** "Filtrele" (birincil), "PDF Dışa Aktar" (ikincil), "CSV İndir" (ikincil).

**Google Stitch İstemi (`E-05`):**
> KarbonTakip masaüstü web uygulaması, Sürdürülebilirlik Yöneticisi rolü.
> Ekran E-05 SKDM Özet ve Hedef Sapma Raporları. Üstte dönem (`donem_yil`, `donem_ay`) ve kapsam (`kapsam_kodu`) filtre çubuğu ile "PDF Dışa Aktar" ve "CSV İndir" düğmeleri.
> Ortada iki yan yana bileşen: Solda tesis bazlı gerçekleşen emisyon vs aylık hedef (`yillik_hedef_tco2 / 12`) yatay çubuk grafiği; sağda "İstisnalarla Yönetim: Hedefi Aşan Tesisler" kırmızı uyarı kartı (`B01 %214,1`, `B05 %123,4`, `B03 %112,2`).
> Altta "Tesis ve Kapsam Bazlı SKDM Özet Tablosu": `birim_kodu`, `birim_adi`, `kapsam_kodu`, kalem sayısı, toplam `hesaplanan_tco2`, aylık hedef ve sapma yüzdesi. Sade, kurumsal, petrol yeşili tonlar.

---

## Ekran E-06: Tesis Hedefi ve Emisyon Katsayıları Yönetimi (Sürdürülebilirlik Yöneticisi)
- **Kullanıcı Rolü:** Sürdürülebilirlik Yöneticisi (`YONETICI`)
- **Amaç:** Tesislerin yıllık karbon hedeflerini (`yillik_hedef_tco2`) ve Kapsam 1-2-3 emisyon katsayıları ile doğrulama eşiklerini tek merkezden güncellemek.
- **Veri Sözlüğü Alanları:** `TESIS_BIRIMI.birim_kodu`, `TESIS_BIRIMI.birim_adi`, `TESIS_BIRIMI.lokasyon`, `TESIS_BIRIMI.yillik_hedef_tco2`, `EMISYON_KATEGORISI.kapsam_kodu`, `EMISYON_KATEGORISI.kategori_adi`, `EMISYON_KATEGORISI.olcu_birimi`, `EMISYON_KATEGORISI.emisyon_katsayisi`, `EMISYON_KATEGORISI.dogrulama_esigi_tco2`
- **Eylem Düğmeleri:** "Yeni Kategori Ekle" (birincil), "Değişiklikleri Kaydet" (ikincil).

**Google Stitch İstemi (`E-06`):**
> KarbonTakip masaüstü web uygulaması, Sürdürülebilirlik Yöneticisi rolü.
> Ekran E-06 Tesis Hedefi ve Emisyon Katsayıları Yönetimi. İki sekmeli yapı: "Emisyon Kategorileri ve Katsayılar" sekmesinde `kapsam_kodu`, `kategori_adi`, `olcu_birimi`, `emisyon_katsayisi`, `dogrulama_esigi_tco2` sütunlu düzenlenebilir tablo ve "Yeni Kategori Ekle" düğmesi; "Tesis Birimleri ve Hedefler" sekmesinde `birim_kodu`, `birim_adi`, `lokasyon`, `yillik_hedef_tco2` tablosu. Sade, kurumsal, petrol yeşili tonlar.
