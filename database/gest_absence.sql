-- Base de données pour la gestion d'absence des étudiants
-- Création de la base de données
CREATE DATABASE IF NOT EXISTS gest_absence CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gest_absence;

-- Table: Utilisateurs
CREATE TABLE IF NOT EXISTS utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    role ENUM('enseignant', 'admin', 'user') NOT NULL DEFAULT 'user',
    password VARCHAR(255) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    etat ENUM('actif', 'inactif') NOT NULL DEFAULT 'actif',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: Specialite
CREATE TABLE IF NOT EXISTS specialite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    abregge VARCHAR(20) NOT NULL UNIQUE,
    intitule VARCHAR(200) NOT NULL,
    nbre_etudiant INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: Cours
CREATE TABLE IF NOT EXISTS cours (
    id INT AUTO_INCREMENT PRIMARY KEY,
    intitule VARCHAR(200) NOT NULL,
    nbre_credit INT NOT NULL,
    quota_horaire INT NOT NULL,
    id_user INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES utilisateurs(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: Etudiant
CREATE TABLE IF NOT EXISTS etudiant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    matricule VARCHAR(50) NOT NULL UNIQUE,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    sexe ENUM('M', 'F') NOT NULL,
    date_naissance DATE NOT NULL,
    lieu_naissance VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telephone VARCHAR(20),
    id_specialite INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_specialite) REFERENCES specialite(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: Plage_horaire
CREATE TABLE IF NOT EXISTS plage_horaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    heure_debut TIME NOT NULL,
    heure_fin TIME NOT NULL,
    description VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: Seance
CREATE TABLE IF NOT EXISTS seance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_seance DATE NOT NULL,
    type_seance ENUM('cours', 'td', 'tp', 'examen') NOT NULL,
    commentaire TEXT,
    id_plage_horaire INT NOT NULL,
    id_cour INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_plage_horaire) REFERENCES plage_horaire(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_cour) REFERENCES cours(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: Presence
CREATE TABLE IF NOT EXISTS presence (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_etudiant INT NOT NULL,
    id_seance INT NOT NULL,
    est_present BOOLEAN NOT NULL DEFAULT FALSE,
    motif TEXT,
    justificatif VARCHAR(255),
    est_justifier BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_etudiant) REFERENCES etudiant(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_seance) REFERENCES seance(id) ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY unique_presence (id_etudiant, id_seance)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertion de données de test
-- Insertion d'un utilisateur admin par défaut (password: admin123)
INSERT INTO utilisateurs (nom, prenom, role, password, email, etat) VALUES
('Admin', 'Système', 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@gest-absence.com', 'actif'),
('Dupont', 'Jean', 'enseignant', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'jean.dupont@gest-absence.com', 'actif'),
('Martin', 'Marie', 'enseignant', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'marie.martin@gest-absence.com', 'actif');

-- Insertion de spécialités
INSERT INTO specialite (abregge, intitule, nbre_etudiant) VALUES
('INFO', 'Informatique', 0),
('MATH', 'Mathématiques', 0),
('PHY', 'Physique', 0);

-- Insertion de plages horaires
INSERT INTO plage_horaire (heure_debut, heure_fin, description) VALUES
('08:00:00', '10:00:00', 'Matinée - Plage 1'),
('10:15:00', '12:15:00', 'Matinée - Plage 2'),
('14:00:00', '16:00:00', 'Après-midi - Plage 1'),
('16:15:00', '18:15:00', 'Après-midi - Plage 2');

-- Insertion de cours
INSERT INTO cours (intitule, nbre_credit, quota_horaire, id_user) VALUES
('Programmation Web', 4, 60, 2),
('Base de données', 3, 45, 2),
('Algorithmes et structures de données', 5, 75, 3);
