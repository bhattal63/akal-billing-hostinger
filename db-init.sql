-- Akal College Council Billing System — MySQL Database Schema
-- Run this once after creating the database in hPanel.
-- Import via: hPanel → Databases → phpMyAdmin → Import

CREATE TABLE IF NOT EXISTS akal_users (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  username      VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role          ENUM('admin','clerk','auditor') NOT NULL DEFAULT 'admin',
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS akal_shops (
  id                          INT AUTO_INCREMENT PRIMARY KEY,
  shop_number                 VARCHAR(50)  NOT NULL UNIQUE,
  tenant_name                 VARCHAR(200),
  father_name                 VARCHAR(200),
  mobile_number               VARCHAR(20),
  address                     TEXT,
  rent                        DECIMAL(10,2) NOT NULL,
  rent_effective_date         DATE NOT NULL,
  annual_increase_percentage  DECIMAL(5,2) NOT NULL DEFAULT 5.00,
  security_deposit            DECIMAL(10,2),
  meter_number                VARCHAR(100),
  status                      ENUM('occupied','vacant') NOT NULL DEFAULT 'occupied',
  rent_history                JSON NOT NULL DEFAULT ('[]'),
  created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS akal_bills (
  id                   INT AUTO_INCREMENT PRIMARY KEY,
  bill_number          VARCHAR(50)   NOT NULL UNIQUE,
  shop_id              INT           NOT NULL,
  bill_month           DATE          NOT NULL,
  previous_reading     DECIMAL(10,2) NOT NULL,
  current_reading      DECIMAL(10,2) NOT NULL,
  units                DECIMAL(10,2) NOT NULL,
  rate_per_unit        DECIMAL(6,2)  NOT NULL DEFAULT 8.00,
  electricity_amount   DECIMAL(10,2) NOT NULL,
  rent_amount          DECIMAL(10,2) NOT NULL,
  total_amount         DECIMAL(10,2) NOT NULL,
  paid_amount          DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  status               ENUM('Unpaid','Partially Paid','Paid') NOT NULL DEFAULT 'Unpaid',
  due_date             DATE,
  created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (shop_id) REFERENCES akal_shops(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS akal_payments (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  bill_id        INT           NOT NULL,
  amount         DECIMAL(10,2) NOT NULL,
  payment_mode   ENUM('cash','bank_transfer','upi','cheque','other') NOT NULL DEFAULT 'cash',
  receipt_number VARCHAR(100),
  remarks        TEXT,
  paid_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (bill_id) REFERENCES akal_bills(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Default admin user (password: akal123)
INSERT IGNORE INTO akal_users (username, password_hash, role)
VALUES ('admin', '$2b$10$//FJ.30LBtNq5jgx9oCKTODc2qeZbHRxrEbv97aQ8/mjp1E2A.9Gu', 'admin');
