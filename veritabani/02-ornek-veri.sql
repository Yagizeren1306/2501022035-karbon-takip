-- =============================================================================
-- KarbonTakip: Kurumsal Karbon Emisyonu Beyan, Doğrulama ve SKDM Raporlama Sistemi
-- Dosya: 02-ornek-veri.sql
-- Açıklama: Her tabloda en az 5 gerçekçi kayıt (Anadolu Metal ve Kalıp Sanayi A.Ş.)
-- =============================================================================

PRAGMA foreign_keys = ON;

-- 1. TESIS_BIRIMI (5 tesis)
INSERT INTO tesis_birimi (birim_id, birim_kodu, birim_adi, lokasyon, yillik_hedef_tco2) VALUES
(1, 'B01', 'Döküm ve Metal İşleme Tesisi',  'Adana AOSB - Blok A', 1200.00),
(2, 'B02', 'CNC Kalıp ve Talaşlı İmalat',   'Adana AOSB - Blok B',  850.00),
(3, 'B03', 'Lojistik ve Sevkiyat Merkezi',  'Adana AOSB - Blok C',  600.00),
(4, 'B04', 'İdari Merkez ve Ar-Ge Birimi',  'Adana AOSB - İdari',   150.00),
(5, 'B05', 'Isıl İşlem ve Kaplama Ünitesi', 'Adana AOSB - Blok D',  950.00);

-- 2. KULLANICI (7 kullanıcı: 4 Veri Sorumlusu, 2 Doğrulayıcı, 1 Yönetici)
INSERT INTO kullanici (kullanici_id, birim_id, ad_soyad, eposta, rol, aktif_mi) VALUES
(1, 1, 'Ahmet Yılmaz',  'ahmet.yilmaz@amksanayi.com.tr',  'VERI_SORUMLUSU', 1),
(2, 2, 'Zeynep Kaya',   'zeynep.kaya@amksanayi.com.tr',   'VERI_SORUMLUSU', 1),
(3, 3, 'Murat Demir',   'murat.demir@amksanayi.com.tr',   'VERI_SORUMLUSU', 1),
(4, 5, 'Elif Arslan',   'elif.arslan@amksanayi.com.tr',   'VERI_SORUMLUSU', 1),
(5, 4, 'Selin Çelik',   'selin.celik@amksanayi.com.tr',   'DOGRULAYICI',    1),
(6, 4, 'Burak Aydın',   'burak.aydin@amksanayi.com.tr',   'DOGRULAYICI',    1),
(7, 4, 'Dr. Kemal Şahin','kemal.sahin@amksanayi.com.tr',  'YONETICI',       1);

-- 3. EMISYON_KATEGORISI (6 kategori: Kapsam-1, Kapsam-2, Kapsam-3)
-- Not: Katsayılar DEFRA / IPCC / Türkiye Ulusal Elektrik Şebekesi (0.00044 tCO2e/kWh) referanslıdır.
INSERT INTO emisyon_kategorisi (kategori_id, kapsam_kodu, kategori_adi, olcu_birimi, emisyon_katsayisi, dogrulama_esigi_tco2) VALUES
(1, 'Kapsam-1', 'Doğalgaz (Fırın ve Isıtma)',     'm3',     0.002020,  60.00),
(2, 'Kapsam-1', 'Motorin (Şirket Filosu)',        'litre',  0.002680,  35.00),
(3, 'Kapsam-1', 'LPG (Forklift ve Saha Araçları)','litre',  0.001550,  15.00),
(4, 'Kapsam-2', 'Şebeke Elektriği Tüketimi',      'kWh',    0.000440,  75.00),
(5, 'Kapsam-3', 'Dış Lojistik Karayolu Taşıma',   'ton-km', 0.000105,  30.00),
(6, 'Kapsam-3', 'Hammadde (Alüminyum Külçe)',     'ton',    1.650000,  80.00);

-- 4. EMISYON_BEYANI (7 dönemlik beyan: 2026 yılı 10. ve 11. ayları)
INSERT INTO emisyon_beyani (beyan_id, birim_id, kullanici_id, donem_yil, donem_ay, durum, son_teslim_tarihi, gonderim_tarihi) VALUES
(1, 1, 1, 2026, 10, 'Onaylandi',  '2026-11-05', '2026-11-03'),
(2, 2, 2, 2026, 10, 'Onaylandi',  '2026-11-05', '2026-11-04'),
(3, 3, 3, 2026, 10, 'Onaylandi',  '2026-11-05', '2026-11-07'), -- 2 gün gecikmeli
(4, 5, 4, 2026, 10, 'Onaylandi',  '2026-11-05', '2026-11-02'),
(5, 1, 1, 2026, 11, 'Incelemede', '2026-12-05', '2026-12-04'),
(6, 2, 2, 2026, 11, 'Revizyon',   '2026-12-05', '2026-12-06'), -- 1 gün gecikmeli ve revizyonda
(7, 3, 3, 2026, 11, 'Onaylandi',  '2026-12-05', '2026-12-03');

-- 5. BEYAN_KALEMI (14 tüketim kalemi; hesaplanan_tco2 = tuketim_miktari * emisyon_katsayisi)
INSERT INTO beyan_kalemi (kalem_id, beyan_id, kategori_id, tuketim_miktari, hesaplanan_tco2, kanit_belge_no, esik_asimi_var) VALUES
-- Beyan 1: B01 Döküm (2026-10) -> Toplam 214.12 tCO2e (Aylık hedef 100.00 -> HEDEF AŞIMI!)
( 1, 1, 1,  28000.00,  56.5600, 'DGZ-2026-10-0041', 0),
( 2, 1, 4, 185000.00,  81.4000, 'ELK-2026-10-0112', 1), -- 81.40 > 75.00 eşik aşımı
( 3, 1, 6,     46.16,  76.1640, 'IRS-2026-10-0891', 0),
-- Beyan 2: B02 CNC Kalıp (2026-10) -> Toplam 66.22 tCO2e (Aylık hedef 70.83 -> Normal)
( 4, 2, 4, 140000.00,  61.6000, 'ELK-2026-10-0115', 0),
( 5, 2, 3,   2980.00,   4.6190, 'LPG-2026-10-0023', 0),
-- Beyan 3: B03 Lojistik (2026-10) -> Toplam 56.11 tCO2e (Aylık hedef 50.00 -> HEDEF AŞIMI!)
( 6, 3, 2,  11500.00,  30.8200, 'YKT-2026-10-0318', 0),
( 7, 3, 5, 240850.00,  25.2893, 'LOJ-2026-10-0509', 0),
-- Beyan 4: B05 Isıl İşlem (2026-10) -> Toplam 97.68 tCO2e (Aylık hedef 79.17 -> HEDEF AŞIMI!)
( 8, 4, 1,  32500.00,  65.6500, 'DGZ-2026-10-0044', 1), -- 65.65 > 60.00 eşik aşımı
( 9, 4, 4,  72800.00,  32.0320, 'ELK-2026-10-0118', 0),
-- Beyan 5: B01 Döküm (2026-11, İncelemede)
(10, 5, 1,  31000.00,  62.6200, 'DGZ-2026-11-0052', 1), -- 62.62 > 60.00 eşik aşımı
(11, 5, 4, 165000.00,  72.6000, 'ELK-2026-11-0129', 0),
-- Beyan 6: B02 CNC Kalıp (2026-11, Revizyon)
(12, 6, 4, 190000.00,  83.6000, 'ELK-2026-11-0131', 1), -- Eşik aşımı ve fatura tutarsızlığı nedeniyle revizyon
-- Beyan 7: B03 Lojistik (2026-11, Onaylandı)
(13, 7, 2,  10200.00,  27.3360, 'YKT-2026-11-0341', 0),
(14, 7, 5, 198000.00,  20.7900, 'LOJ-2026-11-0532', 0);

-- 6. DOGRULAMA_KAYDI (6 doğrulama / denetim izi kaydı)
INSERT INTO dogrulama_kaydi (dogrulama_id, beyan_id, dogrulayici_id, karar, aciklama, islem_tarihi) VALUES
(1, 1, 5, 'Revizyon',  'ELK-2026-10-0112 sayaç okuması eşik değerini aştı; trafo raporu talep edildi.', '2026-11-04'),
(2, 1, 5, 'Onaylandi', 'Trafo raporu ve ek vardiya kaydı doğrulandı; Ekim beyanı onaylandı.',           '2026-11-05'),
(3, 2, 6, 'Onaylandi', 'Tüm elektrik ve LPG faturaları eşik içinde ve belge numaraları tutarlı.',      '2026-11-05'),
(4, 3, 5, 'Onaylandi', 'Gecikmeli gönderildi ancak motorin ve ton-km irsaliyeleri tam doğrulandı.',    '2026-11-08'),
(5, 4, 6, 'Onaylandi', 'Isıl işlem fırın bakımı sonrası artan doğalgaz tüketimi belgeyle teyit edildi.','2026-11-04'),
(6, 6, 5, 'Revizyon',  'ELK-2026-11-0131 faturasındaki kWh tutarı önceki aya göre %35 yüksek; kontrol gerekli.', '2026-12-07');
