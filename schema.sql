-- Estrutura do banco EcoBalance (MySQL 8) com dados de exemplo.
-- Uso: mysql -u seu_usuario -p < schema.sql

CREATE DATABASE IF NOT EXISTS ecobalance
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecobalance;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  points INT NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS consumption (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  consumption_kwh DECIMAL(10,2) NOT NULL,
  recorded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_consumption CHECK (consumption_kwh >= 0),
  CONSTRAINT fk_consumption_user FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS challenges (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  points INT NOT NULL
);

-- A chave única impede que o mesmo desafio seja concluído duas vezes,
-- mesmo que duas requisições cheguem ao mesmo tempo.
CREATE TABLE IF NOT EXISTS user_challenges (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  challenge_id INT NOT NULL,
  completed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_user_challenge UNIQUE (user_id, challenge_id),
  CONSTRAINT fk_uc_user FOREIGN KEY (user_id) REFERENCES users (id),
  CONSTRAINT fk_uc_challenge FOREIGN KEY (challenge_id) REFERENCES challenges (id)
);

CREATE TABLE IF NOT EXISTS points_history (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  points INT NOT NULL,
  reason VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_history_user FOREIGN KEY (user_id) REFERENCES users (id)
);

-- Dados fictícios de exemplo (inseridos só se o banco estiver vazio)
INSERT INTO users (id, name, points)
SELECT * FROM (SELECT 1 AS id, 'Ana' AS name, 120 AS points UNION ALL SELECT 2, 'Bruno', 80 UNION ALL SELECT 3, 'Carla', 150) AS d
WHERE NOT EXISTS (SELECT 1 FROM users);

INSERT INTO points_history (user_id, points, reason)
SELECT id, points, 'Saldo inicial de exemplo' FROM users
WHERE NOT EXISTS (SELECT 1 FROM points_history);

INSERT INTO challenges (id, title, points)
SELECT * FROM (SELECT 1 AS id, 'Reduzir o consumo em 10%' AS title, 50 AS points UNION ALL SELECT 2, 'Desligar aparelhos em espera', 20) AS d
WHERE NOT EXISTS (SELECT 1 FROM challenges);

INSERT INTO consumption (user_id, consumption_kwh, recorded_at)
SELECT * FROM (SELECT 1 AS user_id, 8.40 AS kwh, '2026-08-20 20:00:00' AS dt UNION ALL SELECT 2, 11.20, '2026-08-21 20:00:00' UNION ALL SELECT 3, 6.90, '2026-08-22 20:00:00') AS d
WHERE NOT EXISTS (SELECT 1 FROM consumption);
