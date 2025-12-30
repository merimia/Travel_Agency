-- ============================================
-- Base de données pour Travel Agency
-- Créé le: 2025-12-30
-- ============================================

-- Création de la base de données
CREATE DATABASE IF NOT EXISTS `monbd` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `monbd`;

-- ============================================
-- Table: personne
-- Description: Gère les utilisateurs (clients et administrateurs)
-- ============================================
CREATE TABLE IF NOT EXISTS `personne` (
  `id_pers` INT(11) NOT NULL AUTO_INCREMENT,
  `nom` VARCHAR(100) NOT NULL,
  `prenom` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL UNIQUE,
  `tele` VARCHAR(20) NOT NULL,
  `mdp` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_pers`),
  INDEX `idx_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: depart
-- Description: Gère les villes/pays de départ
-- ============================================
CREATE TABLE IF NOT EXISTS `depart` (
  `id_depart` INT(11) NOT NULL AUTO_INCREMENT,
  `titre` VARCHAR(150) NOT NULL,
  `description` TEXT,
  `prix` INT(11) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_depart`),
  INDEX `idx_titre` (`titre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: arrive
-- Description: Gère les destinations (villes/pays d'arrivée)
-- ============================================
CREATE TABLE IF NOT EXISTS `arrive` (
  `id_arrive` INT(11) NOT NULL AUTO_INCREMENT,
  `titre` VARCHAR(150) NOT NULL,
  `description` TEXT,
  `prix` INT(11) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_arrive`),
  INDEX `idx_titre` (`titre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: options
-- Description: Gère les options de voyage (hôtel, transport)
-- ============================================
CREATE TABLE IF NOT EXISTS `options` (
  `id_opt` VARCHAR(50) NOT NULL,
  `hotele` VARCHAR(150) NOT NULL,
  `transport` VARCHAR(150) NOT NULL,
  `prix` INT(11) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_opt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: reservation
-- Description: Gère les réservations des clients
-- ============================================
CREATE TABLE IF NOT EXISTS `reservation` (
  `id_res` INT(11) NOT NULL AUTO_INCREMENT,
  `id_pers` INT(11) NOT NULL,
  `options` VARCHAR(50) NOT NULL,
  `arrive` VARCHAR(150) NOT NULL,
  `depart` VARCHAR(150) NOT NULL,
  `date` DATE NOT NULL,
  `horaire` VARCHAR(20) NOT NULL,
  `nb_pers` INT(11) NOT NULL DEFAULT 1,
  `prix` INT(11) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_res`),
  FOREIGN KEY (`id_pers`) REFERENCES `personne`(`id_pers`) ON DELETE CASCADE,
  FOREIGN KEY (`options`) REFERENCES `options`(`id_opt`) ON DELETE RESTRICT,
  INDEX `idx_id_pers` (`id_pers`),
  INDEX `idx_date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Insertion de données de test
-- ============================================

-- Insertion de destinations de départ
INSERT INTO `depart` (`titre`, `description`, `prix`) VALUES
('Paris', 'Départ depuis Paris, France', 0),
('Casablanca', 'Départ depuis Casablanca, Maroc', 0),
('Madrid', 'Départ depuis Madrid, Espagne', 100),
('Londres', 'Départ depuis Londres, Royaume-Uni', 150);

-- Insertion de destinations d'arrivée
INSERT INTO `arrive` (`titre`, `description`, `prix`) VALUES
('Marrakech', 'La ville rouge du Maroc', 800),
('Istanbul', 'Carrefour entre l\'Orient et l\'Occident', 1200),
('Dubai', 'Ville moderne des Émirats Arabes Unis', 1500),
('Rome', 'La capitale italienne et ses monuments historiques', 900),
('Bangkok', 'Capitale de la Thaïlande', 1800),
('New York', 'La ville qui ne dort jamais', 2500);

-- Insertion d'options de voyage
INSERT INTO `options` (`id_opt`, `hotele`, `transport`, `prix`) VALUES
('ECO', 'Hôtel 2 étoiles', 'Bus', 200),
('STANDARD', 'Hôtel 3 étoiles', 'Train', 400),
('CONFORT', 'Hôtel 4 étoiles', 'Avion (classe économique)', 800),
('PREMIUM', 'Hôtel 5 étoiles', 'Avion (classe affaires)', 1500),
('LUXE', 'Resort 5 étoiles luxe', 'Avion (première classe)', 3000);

-- Insertion d'un utilisateur admin (mot de passe: admin123)
-- Le mot de passe est hashé avec password_hash() en PHP
INSERT INTO `personne` (`nom`, `prenom`, `email`, `tele`, `mdp`) VALUES
('Admin', 'Système', 'admin@travel-agency.com', '0600000000', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

-- Insertion de quelques utilisateurs de test (mot de passe: test123)
INSERT INTO `personne` (`nom`, `prenom`, `email`, `tele`, `mdp`) VALUES
('Dupont', 'Jean', 'jean.dupont@example.com', '0612345678', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('Martin', 'Sophie', 'sophie.martin@example.com', '0698765432', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('Bernard', 'Lucas', 'lucas.bernard@example.com', '0656781234', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

-- Insertion de quelques réservations de test
INSERT INTO `reservation` (`id_pers`, `options`, `arrive`, `depart`, `date`, `horaire`, `nb_pers`, `prix`) VALUES
(2, 'STANDARD', 'Marrakech', 'Paris', '2025-07-15', '10:00', 2, 2400),
(3, 'CONFORT', 'Istanbul', 'Casablanca', '2025-08-20', '14:30', 4, 8000),
(4, 'PREMIUM', 'Dubai', 'Madrid', '2025-09-10', '09:00', 2, 6200);

-- ============================================
-- Fin du script SQL
-- ============================================

