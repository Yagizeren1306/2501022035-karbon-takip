-- =============================================================================
-- KarbonTakip: Kurumsal Karbon Emisyonu Beyan, Doğrulama ve SKDM Raporlama Sistemi
-- Dosya: 01-tablolar.sql
-- Veritabanı: SQLite 3 (PRAGMA foreign_keys = ON)
-- Açıklama: 3NF normalizasyon kurallarına uygun 6 tablo, PK/FK, UNIQUE ve CHECK kısıtları
-- =============================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS dogrulama_kaydi;
DROP TABLE IF EXISTS beyan_kalemi;
DROP TABLE IF EXISTS emisyon_beyani;
DROP TABLE IF EXISTS emisyon_kategorisi;
DROP TABLE IF EXISTS kullanici;
DROP TABLE IF EXISTS tesis_birimi;

-- 1. TESIS_BIRIMI: Kurumun emisyon beyanında bulunan operasyonel tesisleri
CREATE TABLE tesis_birimi (
    birim_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    birim_kodu        VARCHAR(10)  NOT NULL UNIQUE,
    birim_adi         VARCHAR(100) NOT NULL,
    lokasyon          VARCHAR(100) NOT NULL,
    yillik_hedef_tco2 DECIMAL(10,2) NOT NULL CHECK (yillik_hedef_tco2 > 0)
);

-- 2. KULLANICI: Sistemin 3 rolüne sahip yetkili kullanıcıları
CREATE TABLE kullanici (
    kullanici_id INTEGER PRIMARY KEY AUTOINCREMENT,
    birim_id     INTEGER      NOT NULL REFERENCES tesis_birimi(birim_id) ON DELETE RESTRICT,
    ad_soyad     VARCHAR(100) NOT NULL,
    eposta       VARCHAR(120) NOT NULL UNIQUE,
    rol          VARCHAR(20)  NOT NULL CHECK (rol IN ('VERI_SORUMLUSU', 'DOGRULAYICI', 'YONETICI')),
    aktif_mi     INTEGER      NOT NULL DEFAULT 1 CHECK (aktif_mi IN (0, 1))
);

-- 3. EMISYON_KATEGORISI: Kapsam 1-2-3 emisyon türleri, katsayıları ve doğrulama eşikleri
CREATE TABLE emisyon_kategorisi (
    kategori_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    kapsam_kodu          VARCHAR(15)   NOT NULL CHECK (kapsam_kodu IN ('Kapsam-1', 'Kapsam-2', 'Kapsam-3')),
    kategori_adi         VARCHAR(100)  NOT NULL UNIQUE,
    olcu_birimi          VARCHAR(20)   NOT NULL,
    emisyon_katsayisi    DECIMAL(10,6) NOT NULL CHECK (emisyon_katsayisi > 0),
    dogrulama_esigi_tco2 DECIMAL(10,2) NOT NULL CHECK (dogrulama_esigi_tco2 > 0)
);

-- 4. EMISYON_BEYANI: Birimlerin dönemlik (yıl/ay) karbon beyan başlık kayıtları
CREATE TABLE emisyon_beyani (
    beyan_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    birim_id          INTEGER     NOT NULL REFERENCES tesis_birimi(birim_id) ON DELETE RESTRICT,
    kullanici_id      INTEGER     NOT NULL REFERENCES kullanici(kullanici_id) ON DELETE RESTRICT,
    donem_yil         INTEGER     NOT NULL CHECK (donem_yil BETWEEN 2024 AND 2035),
    donem_ay          INTEGER     NOT NULL CHECK (donem_ay BETWEEN 1 AND 12),
    durum             VARCHAR(20) NOT NULL DEFAULT 'Taslak'
                      CHECK (durum IN ('Taslak', 'Incelemede', 'Revizyon', 'Onaylandi', 'Reddedildi')),
    son_teslim_tarihi DATE        NOT NULL,
    gonderim_tarihi   DATE,
    UNIQUE (birim_id, donem_yil, donem_ay)
);

-- 5. BEYAN_KALEMI: Beyan ile Emisyon Kategorisi arasındaki M:N ilişkiyi çözen ara tablo
CREATE TABLE beyan_kalemi (
    kalem_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    beyan_id        INTEGER       NOT NULL REFERENCES emisyon_beyani(beyan_id) ON DELETE CASCADE,
    kategori_id     INTEGER       NOT NULL REFERENCES emisyon_kategorisi(kategori_id) ON DELETE RESTRICT,
    tuketim_miktari DECIMAL(12,2) NOT NULL CHECK (tuketim_miktari > 0),
    hesaplanan_tco2 DECIMAL(12,4) NOT NULL CHECK (hesaplanan_tco2 >= 0),
    kanit_belge_no  VARCHAR(50)   NOT NULL CHECK (LENGTH(TRIM(kanit_belge_no)) >= 4),
    esik_asimi_var  INTEGER       NOT NULL DEFAULT 0 CHECK (esik_asimi_var IN (0, 1))
);

-- 6. DOGRULAMA_KAYDI: Beyanlara verilen onay/revizyon/red kararlarının denetim izi
CREATE TABLE dogrulama_kaydi (
    dogrulama_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    beyan_id       INTEGER      NOT NULL REFERENCES emisyon_beyani(beyan_id) ON DELETE CASCADE,
    dogrulayici_id INTEGER      NOT NULL REFERENCES kullanici(kullanici_id) ON DELETE RESTRICT,
    karar          VARCHAR(20)  NOT NULL CHECK (karar IN ('Onaylandi', 'Revizyon', 'Reddedildi')),
    aciklama       VARCHAR(300) NOT NULL CHECK (LENGTH(TRIM(aciklama)) >= 5),
    islem_tarihi   DATE         NOT NULL
);
