CREATE DATABASE IF NOT EXISTS uas_aktivitas;
USE uas_aktivitas;

-- ======================
-- TABLE USERS
-- ======================
CREATE TABLE Users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ======================
-- TABLE AKTIVITAS (MASTER)
-- ======================
CREATE TABLE Aktivitas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  judul_aktivitas VARCHAR(100) NOT NULL,
  kategori VARCHAR(50) NOT NULL,
  tanggal DATE NOT NULL,
  UserId INT NOT NULL,
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_user
    FOREIGN KEY (UserId)
    REFERENCES Users(id)
    ON DELETE CASCADE
);

-- ======================
-- TABLE DETAIL AKTIVITAS (DETAIL)
-- ======================
CREATE TABLE DetailAktivitas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  deskripsi_detail VARCHAR(255) NOT NULL,
  durasi INT NOT NULL,
  status ENUM('selesai','belum') NOT NULL,
  AktivitasId INT NOT NULL,
  createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_aktivitas
    FOREIGN KEY (AktivitasId)
    REFERENCES Aktivitas(id)
    ON DELETE CASCADE
);

-- ======================
-- AKUN DUMMY (LOGIN)
-- ======================
INSERT INTO Users (name, email, password)
VALUES (
  'Admin',
  'admin@email.com',
  '$2a$10$wqkPj8V6hH0Xv3Qm0qKk1uZl0kH6xq5G6E9W4U8N6S3KpE5z'
);