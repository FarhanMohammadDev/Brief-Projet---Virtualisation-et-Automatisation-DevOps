#!/usr/bin/env bash
set -e

# تحديث النظام
dnf -y update

# أدوات أساسية
dnf -y install dnf-plugins-core wget

# تثبيت MySQL 8
dnf -y install https://dev.mysql.com/get/mysql80-community-release-el9-1.noarch.rpm
dnf -y config-manager --set-enabled mysql80-community
dnf -y install mysql-community-server

# تشغيل MySQL
systemctl enable --now mysqld
sleep 5

# إنشاء قاعدة بيانات وجداول
mysql -u root <<SQL
CREATE DATABASE IF NOT EXISTS demo_db;
USE demo_db;
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100),
  email VARCHAR(100),
  date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (nom,email) VALUES
('Farhan','farhan@gmail.com'),
('mohammad','mohammad@example.com'),
('happy','happy@example.com');
SQL
