-- 1. Kullanıcılar ve Roller (Yetkilendirme için)
CREATE TABLE kullanicilar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    isim VARCHAR(100) NOT NULL,
    eposta VARCHAR(100) UNIQUE NOT NULL,
    sifre VARCHAR(255) NOT NULL,
    rol ENUM('antrenor', 'veli') NOT NULL,
    olusturulma_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Yaş Grupları / Takımlar (Örn: U12, U14 vb.)
CREATE TABLE gruplar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    grup_adi VARCHAR(50) NOT NULL, -- Örn: "U12 (Salı - Perşembe 17:00)", "U14"
    yas_araligi VARCHAR(20) NOT NULL, -- Örn: "11-12", "13-14"
    antrenman_gunleri VARCHAR(100) -- Örn: "Salı, Perşembe 17:00"
);

-- 3. Sporcular (Hocanın Notu: veli_id mutlaka olmalı!)
CREATE TABLE sporcular (
    id INT AUTO_INCREMENT PRIMARY KEY,
    veli_id INT NOT NULL,
    grup_id INT NOT NULL,
    isim VARCHAR(100) NOT NULL,
    dogum_tarihi DATE NOT NULL,
    tc_no VARCHAR(11),
    kayit_tarihi DATE DEFAULT (CURRENT_DATE),
    durum TINYINT(1) DEFAULT 1, -- 1: Aktif, 0: Pasif
    FOREIGN KEY (veli_id) REFERENCES kullanicilar(id) ON DELETE CASCADE,
    FOREIGN KEY (grup_id) REFERENCES gruplar(id) ON DELETE RESTRICT
);

-- 4. Antrenman Seansları (Yoklama başlığı için)
CREATE TABLE antrenmanlar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    grup_id INT NOT NULL,
    tarih DATE NOT NULL,
    saat TIME,
    aciklama VARCHAR(255),
    FOREIGN KEY (grup_id) REFERENCES gruplar(id) ON DELETE CASCADE
);

-- 5. Yoklama Kayıtları
CREATE TABLE yoklamalar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    antrenman_id INT NOT NULL,
    sporcu_id INT NOT NULL,
    katildi TINYINT(1) NOT NULL, -- 1: Geldi, 0: Gelmedi (İzinli/Raporlu için ek sütun yapılabilir)
    FOREIGN KEY (antrenman_id) REFERENCES antrenmanlar(id) ON DELETE CASCADE,
    FOREIGN KEY (sporcu_id) REFERENCES sporcular(id) ON DELETE CASCADE,
    UNIQUE KEY benzersiz_yoklama (antrenman_id, sporcu_id)
);