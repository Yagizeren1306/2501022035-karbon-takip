#!/usr/bin/env python3
"""
KarbonTakip — SQLite 3 Kurulum, Rapor Sorguları ve 8 Test Doğrulama Betiği
Hazırlayan: Yağız Eren Çırpılar (2501022035)
Kullanım:   python veritabani/veritabani_calistir.py
"""
import sqlite3
import sys
from pathlib import Path

BASE = Path(__file__).resolve().parent
DB_PATH = BASE / "karbontakip.db"


def print_table(title: str, cols: list[str], rows: list[tuple]) -> None:
    print(f"\n=== {title} ===")
    widths = [max(len(str(c)), *(len(str(r[i])) for r in rows)) if rows else len(str(c)) for i, c in enumerate(cols)]
    header = " | ".join(str(c).ljust(widths[i]) for i, c in enumerate(cols))
    sep = "-+-".join("-" * w for w in widths)
    print(header)
    print(sep)
    for r in rows:
        print(" | ".join(str(r[i]).ljust(widths[i]) for i in range(len(cols))))


def main() -> int:
    if sys.stdout.encoding and sys.stdout.encoding.lower() != "utf-8":
        try:
            sys.stdout.reconfigure(encoding="utf-8")
        except Exception:
            pass

    if DB_PATH.exists():
        DB_PATH.unlink()

    conn = sqlite3.connect(DB_PATH)
    conn.execute("PRAGMA foreign_keys = ON;")

    # 1. Tablolar ve Örnek Veri
    conn.executescript((BASE / "01-tablolar.sql").read_text(encoding="utf-8"))
    conn.executescript((BASE / "02-ornek-veri.sql").read_text(encoding="utf-8"))
    print(f"[OK] Veritabanı oluşturuldu: {DB_PATH.name}")

    tables = [
        "tesis_birimi",
        "kullanici",
        "emisyon_kategorisi",
        "emisyon_beyani",
        "beyan_kalemi",
        "dogrulama_kaydi",
    ]
    counts = [(t, conn.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]) for t in tables]
    print_table("TABLO KAYIT SAYILARI (Her Tablo >= 5)", ["Tablo Adı", "Kayıt Sayısı"], counts)

    # 2. Rapor ve İş Sorguları (03-sorgular.sql)
    sql3 = (BASE / "03-sorgular.sql").read_text(encoding="utf-8")
    stmts = [
        s.strip()
        for s in sql3.split(";")
        if s.strip() and not all(line.strip().startswith("--") or not line.strip() for line in s.strip().splitlines())
    ]
    q_titles = [
        "SORGU 1 (R-01: Tesis ve Kapsam Bazlı SKDM Özet Raporu)",
        "SORGU 2 (R-02: Aylık Karbon Hedefini Aşan Tesisler — İstisna Raporu)",
        "SORGU 3 (R-03: Doğrulama Bekleyen / Revizyondaki Beyanlar)",
        "SORGU 4 (R-04: Doğrulama Denetim İzi Tarihçesi)",
    ]
    query_rows = []
    for idx, stmt in enumerate(stmts):
        cur = conn.execute(stmt)
        cols = [d[0] for d in cur.description]
        rows = cur.fetchall()
        query_rows.append(rows)
        title = q_titles[idx] if idx < len(q_titles) else f"SORGU {idx + 1}"
        print_table(title, cols, rows)

    # 3. 8 Sistem Test Senaryosu (T-01 .. T-08)
    tests = []

    # T-01: Mükerrer dönem engelleme
    try:
        conn.execute(
            "INSERT INTO emisyon_beyani (birim_id, kullanici_id, donem_yil, donem_ay, durum, son_teslim_tarihi, gonderim_tarihi) "
            "VALUES (1, 1, 2026, 10, 'Taslak', '2026-11-05', '2026-11-04')"
        )
        tests.append(("T-01", "HATA", "Mükerrer kayıt beklenmeyen biçimde eklendi"))
    except sqlite3.IntegrityError as e:
        tests.append(("T-01", "BAŞARILI", f"Mükerrer dönem engellendi ({e})"))

    # T-02: Boş kanıt belgesi engelleme
    try:
        conn.execute(
            "INSERT INTO beyan_kalemi (beyan_id, kategori_id, tuketim_miktari, hesaplanan_tco2, kanit_belge_no, esik_asimi_var) "
            "VALUES (5, 4, 10000.00, 4.4000, '   ', 0)"
        )
        tests.append(("T-02", "HATA", "Boş kanıt belgesi engellenemedi"))
    except sqlite3.IntegrityError as e:
        tests.append(("T-02", "BAŞARILI", f"Boş kanıt belgesi engellendi ({e})"))

    # T-03: Negatif tüketim engelleme
    try:
        conn.execute(
            "INSERT INTO beyan_kalemi (beyan_id, kategori_id, tuketim_miktari, hesaplanan_tco2, kanit_belge_no, esik_asimi_var) "
            "VALUES (5, 4, -500.00, 0.0000, 'ELK-2026-11-9999', 0)"
        )
        tests.append(("T-03", "HATA", "Negatif tüketim engellenemedi"))
    except sqlite3.IntegrityError as e:
        tests.append(("T-03", "BAŞARILI", f"Negatif tüketim engellendi ({e})"))

    # T-04: Eşik üstü kalem -> esik_asimi_var = 1
    conn.execute("SAVEPOINT sp_t04;")
    conn.execute(
        "INSERT INTO beyan_kalemi (beyan_id, kategori_id, tuketim_miktari, hesaplanan_tco2, kanit_belge_no, esik_asimi_var) "
        "SELECT 5, kategori_id, 35000.00, ROUND(35000.00 * emisyon_katsayisi, 4), 'DGZ-2026-11-9001', "
        "CASE WHEN (35000.00 * emisyon_katsayisi) > dogrulama_esigi_tco2 THEN 1 ELSE 0 END "
        "FROM emisyon_kategorisi WHERE kategori_id = 1"
    )
    r4 = conn.execute("SELECT hesaplanan_tco2, esik_asimi_var FROM beyan_kalemi WHERE kanit_belge_no='DGZ-2026-11-9001'").fetchone()
    conn.execute("ROLLBACK TO sp_t04;")
    tests.append(("T-04", "BAŞARILI" if (r4 == (70.7, 1)) else "HATA", f"tCO2e={r4[0]}, esik_asimi_var={r4[1]}"))

    # T-05: Onay kararı ve denetim izi
    conn.execute("SAVEPOINT sp_t05;")
    conn.execute(
        "INSERT INTO dogrulama_kaydi (beyan_id, dogrulayici_id, karar, aciklama, islem_tarihi) "
        "VALUES (5, 5, 'Onaylandi', 'Kasım ayı doğalgaz ve elektrik sayaç kayıtları doğrulandı.', '2026-12-06')"
    )
    conn.execute("UPDATE emisyon_beyani SET durum = 'Onaylandi' WHERE beyan_id = 5")
    d5 = conn.execute("SELECT durum FROM emisyon_beyani WHERE beyan_id = 5").fetchone()[0]
    k5 = conn.execute("SELECT COUNT(*) FROM dogrulama_kaydi WHERE beyan_id = 5").fetchone()[0]
    conn.execute("ROLLBACK TO sp_t05;")
    tests.append(("T-05", "BAŞARILI" if (d5 == "Onaylandi" and k5 == 1) else "HATA", f"durum='{d5}', denetim_izi={k5}"))

    # T-06: İstisna raporu doğruluğu (B01 = 214.12 / %214.1)
    r2 = query_rows[1]
    ok6 = len(r2) == 3 and r2[0][0] == "B01" and r2[0][3] == 214.12
    tests.append(("T-06", "BAŞARILI" if ok6 else "HATA", f"{len(r2)} hedef aşan tesis (En yüksek: {r2[0][0]}={r2[0][3]} tCO2e)"))

    # T-07: Eşik altı normal kalem -> esik_asimi_var = 0
    conn.execute("SAVEPOINT sp_t07;")
    conn.execute(
        "INSERT INTO beyan_kalemi (beyan_id, kategori_id, tuketim_miktari, hesaplanan_tco2, kanit_belge_no, esik_asimi_var) "
        "SELECT 5, kategori_id, 10000.00, ROUND(10000.00 * emisyon_katsayisi, 4), 'DGZ-2026-11-9002', "
        "CASE WHEN (10000.00 * emisyon_katsayisi) > dogrulama_esigi_tco2 THEN 1 ELSE 0 END "
        "FROM emisyon_kategorisi WHERE kategori_id = 1"
    )
    r7 = conn.execute("SELECT hesaplanan_tco2, esik_asimi_var FROM beyan_kalemi WHERE kanit_belge_no='DGZ-2026-11-9002'").fetchone()
    conn.execute("ROLLBACK TO sp_t07;")
    tests.append(("T-07", "BAŞARILI" if (r7 == (20.2, 0)) else "HATA", f"tCO2e={r7[0]}, esik_asimi_var={r7[1]}"))

    # T-08: Red kararı + kısa açıklama engelleme
    conn.execute("SAVEPOINT sp_t08;")
    short_blocked = False
    try:
        conn.execute(
            "INSERT INTO dogrulama_kaydi (beyan_id, dogrulayici_id, karar, aciklama, islem_tarihi) "
            "VALUES (5, 5, 'Reddedildi', 'Yok', '2026-12-06')"
        )
    except sqlite3.IntegrityError:
        short_blocked = True
    conn.execute(
        "INSERT INTO dogrulama_kaydi (beyan_id, dogrulayici_id, karar, aciklama, islem_tarihi) "
        "VALUES (5, 5, 'Reddedildi', 'Fatura dönemi uyuşmuyor, yöneticiye eskale edildi.', '2026-12-06')"
    )
    conn.execute("UPDATE emisyon_beyani SET durum = 'Reddedildi' WHERE beyan_id = 5")
    d8 = conn.execute("SELECT durum FROM emisyon_beyani WHERE beyan_id = 5").fetchone()[0]
    conn.execute("ROLLBACK TO sp_t08;")
    tests.append(("T-08", "BAŞARILI" if (short_blocked and d8 == "Reddedildi") else "HATA", f"Kısa açıklama engellendi, durum='{d8}'"))

    print_table("SİSTEM TEST SONUÇLARI (T-01 .. T-08)", ["Test", "Durum", "Ayrıntı"], tests)
    passed = sum(1 for _, st, _ in tests if st == "BAŞARILI")
    print(f"\nÖZET: {passed}/{len(tests)} test BAŞARILI.")
    conn.close()
    return 0 if passed == len(tests) else 1


if __name__ == "__main__":
    raise SystemExit(main())
