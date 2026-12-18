-- =============================================================================
-- KarbonTakip: Kurumsal Karbon Emisyonu Beyan, Doğrulama ve SKDM Raporlama Sistemi
-- Dosya: 03-sorgular.sql
-- Açıklama: Rapor sorgusu (JOIN + GROUP BY) dahil 4 iş sorgusu
-- =============================================================================

-- SORGU 1 (ANA RAPOR — R-01: Tesis ve Kapsam Bazlı Onaylı SKDM Emisyon Özet Raporu)
-- İlgili ihtiyaçlar: İ-09, İ-10 | JOIN + GROUP BY + ROUND + CASE (Hedef Sapma)
SELECT
    t.birim_kodu                                       AS "Birim Kodu",
    t.birim_adi                                        AS "Tesis Birimi",
    k.kapsam_kodu                                      AS "Kapsam",
    COUNT(bk.kalem_id)                                 AS "Kalem Sayısı",
    ROUND(SUM(bk.hesaplanan_tco2), 2)                  AS "Toplam Emisyon (tCO2e)",
    ROUND(t.yillik_hedef_tco2 / 12.0, 2)               AS "Aylık Hedef (tCO2e)"
FROM emisyon_beyani eb
JOIN tesis_birimi       t  ON eb.birim_id    = t.birim_id
JOIN beyan_kalemi       bk ON eb.beyan_id    = bk.beyan_id
JOIN emisyon_kategorisi k  ON bk.kategori_id = k.kategori_id
WHERE eb.durum = 'Onaylandi'
  AND eb.donem_yil = 2026
  AND eb.donem_ay  = 10
GROUP BY t.birim_kodu, t.birim_adi, k.kapsam_kodu, t.yillik_hedef_tco2
ORDER BY t.birim_kodu, k.kapsam_kodu;


-- SORGU 2 (İSTİSNA RAPORU — R-02: Aylık Karbon Hedefini Aşan Tesisler / İstisnalarla Yönetim)
-- İlgili ihtiyaç: İ-10 | JOIN + GROUP BY + HAVING
SELECT
    t.birim_kodu                                                          AS "Birim Kodu",
    t.birim_adi                                                           AS "Tesis Birimi",
    eb.donem_yil || '-' || printf('%02d', eb.donem_ay)                    AS "Dönem",
    ROUND(SUM(bk.hesaplanan_tco2), 2)                                     AS "Gerçekleşen (tCO2e)",
    ROUND(t.yillik_hedef_tco2 / 12.0, 2)                                  AS "Aylık Hedef (tCO2e)",
    ROUND((SUM(bk.hesaplanan_tco2) / (t.yillik_hedef_tco2 / 12.0)) * 100, 1) AS "Gerçekleşme (%)"
FROM emisyon_beyani eb
JOIN tesis_birimi t  ON eb.birim_id = t.birim_id
JOIN beyan_kalemi bk ON eb.beyan_id = bk.beyan_id
WHERE eb.durum = 'Onaylandi'
GROUP BY eb.beyan_id, t.birim_kodu, t.birim_adi, eb.donem_yil, eb.donem_ay, t.yillik_hedef_tco2
HAVING SUM(bk.hesaplanan_tco2) > (t.yillik_hedef_tco2 / 12.0)
ORDER BY "Gerçekleşme (%)" DESC;


-- SORGU 3 (DOĞRULAMA BEKLEYEN / REVİZYONDAKİ VE EŞİK AŞIMI İÇEREN BEYANLAR)
-- İlgili ihtiyaçlar: İ-05, İ-06, İ-07
SELECT
    eb.beyan_id                                        AS "Beyan No",
    t.birim_adi                                        AS "Tesis Birimi",
    u.ad_soyad                                         AS "Veri Sorumlusu",
    eb.donem_yil || '-' || printf('%02d', eb.donem_ay) AS "Dönem",
    eb.durum                                           AS "Durum",
    CASE
        WHEN eb.gonderim_tarihi > eb.son_teslim_tarihi THEN 'Gecikmeli'
        ELSE 'Zamanında'
    END                                                AS "Teslim Durumu",
    SUM(bk.esik_asimi_var)                             AS "Eşik Aşan Kalem",
    ROUND(SUM(bk.hesaplanan_tco2), 2)                  AS "Toplam tCO2e"
FROM emisyon_beyani eb
JOIN tesis_birimi t  ON eb.birim_id     = t.birim_id
JOIN kullanici    u  ON eb.kullanici_id = u.kullanici_id
JOIN beyan_kalemi bk ON eb.beyan_id     = bk.beyan_id
WHERE eb.durum IN ('Incelemede', 'Revizyon')
GROUP BY eb.beyan_id, t.birim_adi, u.ad_soyad, eb.donem_yil, eb.donem_ay,
         eb.durum, eb.gonderim_tarihi, eb.son_teslim_tarihi
ORDER BY eb.son_teslim_tarihi ASC;


-- SORGU 4 (DENETİM İZİ RAPORU: Doğrulama Uzmanı Bazında Karar Tarihçesi)
-- İlgili ihtiyaç: İ-08 | Çoklu JOIN
SELECT
    dk.dogrulama_id                                    AS "Kayıt No",
    eb.beyan_id                                        AS "Beyan No",
    t.birim_kodu                                       AS "Birim",
    eb.donem_yil || '-' || printf('%02d', eb.donem_ay) AS "Dönem",
    du.ad_soyad                                        AS "Doğrulama Uzmanı",
    dk.karar                                           AS "Karar",
    dk.islem_tarihi                                    AS "İşlem Tarihi",
    dk.aciklama                                        AS "Açıklama"
FROM dogrulama_kaydi dk
JOIN emisyon_beyani eb ON dk.beyan_id       = eb.beyan_id
JOIN tesis_birimi   t  ON eb.birim_id       = t.birim_id
JOIN kullanici      du ON dk.dogrulayici_id = du.kullanici_id
ORDER BY dk.islem_tarihi DESC, dk.dogrulama_id DESC;
