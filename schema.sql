CREATE DATABASE IF NOT EXISTS arena212_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE arena212_db;



CREATE TABLE IF NOT EXISTS jeux (
    id_jeu INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL UNIQUE,
    genre VARCHAR(50) NOT NULL,
    plateforme VARCHAR(20) NOT NULL,

    CONSTRAINT chk_jeux_plateforme
        CHECK (plateforme IN ('PC', 'Console', 'Mobile'))
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS joueurs (
    id_joueur INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    pseudo VARCHAR(50) NOT NULL UNIQUE,
    nom_complet VARCHAR(120) NOT NULL,
    email VARCHAR(254) NOT NULL UNIQUE,
    ville VARCHAR(80) NOT NULL,
    date_naissance DATE NULL,
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE)
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS tournois (
    id_tournoi INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(120) NOT NULL,
    jeu_id INT UNSIGNED NOT NULL,
    ville VARCHAR(80) NOT NULL,
    date_tournoi DATE NOT NULL,
    prize_pool_dh DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    statut VARCHAR(20) NOT NULL DEFAULT 'a_venir',

    CONSTRAINT chk_tournois_prize_pool
        CHECK (prize_pool_dh >= 0),

    CONSTRAINT chk_tournois_statut
        CHECK (statut IN ('a_venir', 'en_cours', 'termine')),

    CONSTRAINT fk_tournois_jeux
        FOREIGN KEY (jeu_id)
        REFERENCES jeux (id_jeu)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE IF NOT EXISTS inscriptions (
    joueur_id INT UNSIGNED NOT NULL,
    tournoi_id INT UNSIGNED NOT NULL,
    date_inscription DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    classement_final INT NULL DEFAULT NULL,
    points_gagnes INT NOT NULL DEFAULT 0,

    PRIMARY KEY (joueur_id, tournoi_id),

    CONSTRAINT chk_inscriptions_classement
        CHECK (classement_final IS NULL OR classement_final > 0),

    CONSTRAINT chk_inscriptions_points
        CHECK (points_gagnes >= 0),

    CONSTRAINT fk_inscriptions_joueurs
        FOREIGN KEY (joueur_id)
        REFERENCES joueurs (id_joueur)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_inscriptions_tournois
        FOREIGN KEY (tournoi_id)
        REFERENCES tournois (id_tournoi)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;