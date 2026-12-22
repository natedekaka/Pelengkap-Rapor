-- Migrasi untuk database lama: master data kepala sekolah
-- Jalankan sekali: mariadb -u root -p pelengkap_rapor < sql/update-kepala-sekolah.sql

CREATE TABLE IF NOT EXISTS kepala_sekolah (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  nip VARCHAR(30) NOT NULL,
  aktif TINYINT(1) NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Pindahkan kepala sekolah yang sedang aktif dari tabel settings
INSERT INTO kepala_sekolah (nama, nip, aktif)
SELECT
  COALESCE((SELECT setting_value FROM settings WHERE setting_key = 'kepala_sekolah'), ''),
  REGEXP_REPLACE(COALESCE((SELECT setting_value FROM settings WHERE setting_key = 'nip_kepsek'), ''), '^NIP\\.?\\s*', ''),
  1
WHERE NOT EXISTS (SELECT 1 FROM kepala_sekolah);

-- Tambahkan dua kepala sekolah yang pernah menjabat
INSERT INTO kepala_sekolah (nama, nip, aktif)
SELECT 'Drs. Deden Musa', '196409211988031003', 0
WHERE NOT EXISTS (SELECT 1 FROM kepala_sekolah WHERE nip = '196409211988031003');

INSERT INTO kepala_sekolah (nama, nip, aktif)
SELECT 'Lina Kuslina, M.Pd.', '197105281997022002', 0
WHERE NOT EXISTS (SELECT 1 FROM kepala_sekolah WHERE nip = '197105281997022002');

-- Pastikan hanya satu yang aktif
UPDATE kepala_sekolah SET aktif = 0 WHERE id NOT IN (SELECT id FROM (SELECT id FROM kepala_sekolah WHERE aktif = 1 ORDER BY id LIMIT 1) t);
