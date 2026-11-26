-- ------------------------------------------------------------
-- Base : agence_loc2 (version initiale, parties 1 à 7 du TP)
-- Reconstitution à partir du TP : 4 tables, 3 relations, données de test
-- ------------------------------------------------------------

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS `agence_loc2` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `agence_loc2`;

-- ------------------------------------------------------------
-- Structure des tables parents
-- ------------------------------------------------------------

CREATE TABLE `voitures` (
  `id_voiture` int(11) NOT NULL AUTO_INCREMENT,
  `immatriculation` varchar(10) NOT NULL,
  `marque` varchar(30) NOT NULL,
  `modele` varchar(30) NOT NULL,
  `couleur` varchar(20) NOT NULL,
  `annee` int(11) NOT NULL,
  `kilometrage` int(11) NOT NULL,
  `carburant` varchar(20) NOT NULL,
  `tarif_jour` decimal(6,2) NOT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_voiture`),
  UNIQUE KEY `immatriculation` (`immatriculation`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `clients` (
  `id_client` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `date_naissance` date NOT NULL,
  `email` varchar(100) NOT NULL,
  `telephone` varchar(15) NOT NULL,
  `ville` varchar(50) NOT NULL,
  `numero_permis` varchar(20) NOT NULL,
  `date_permis` date NOT NULL,
  PRIMARY KEY (`id_client`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `numero_permis` (`numero_permis`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Structure des tables enfants
-- ------------------------------------------------------------

CREATE TABLE `reparations` (
  `id_reparation` int(11) NOT NULL AUTO_INCREMENT,
  `id_voiture` int(11) NOT NULL,
  `date_reparation` date NOT NULL,
  `description` varchar(255) NOT NULL,
  `cout` decimal(8,2) NOT NULL,
  `garage` varchar(50) NOT NULL,
  PRIMARY KEY (`id_reparation`),
  KEY `id_voiture` (`id_voiture`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `locations` (
  `id_location` int(11) NOT NULL AUTO_INCREMENT,
  `id_client` int(11) NOT NULL,
  `id_voiture` int(11) NOT NULL,
  `date_debut` date NOT NULL,
  `date_fin` date NOT NULL,
  `km_depart` int(11) NOT NULL,
  `km_retour` int(11) DEFAULT NULL,
  `montant_total` decimal(8,2) NOT NULL,
  PRIMARY KEY (`id_location`),
  KEY `id_client` (`id_client`),
  KEY `id_voiture` (`id_voiture`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Données de test (tables parents d'abord, puis tables enfants)
-- ------------------------------------------------------------

INSERT INTO `voitures` (`id_voiture`, `immatriculation`, `marque`, `modele`, `couleur`, `annee`, `kilometrage`, `carburant`, `tarif_jour`, `disponible`) VALUES
(1, 'AB-123-CD', 'Peugeot', '208', 'Blanc', 2022, 38500, 'Essence', 39.90, 1),
(2, 'EF-456-GH', 'Renault', 'Clio', 'Rouge', 2021, 52000, 'Diesel', 35.00, 1),
(3, 'IJ-789-KL', 'Mercedes', 'Classe A', 'Noir', 2023, 21000, 'Hybride', 69.00, 0),
(4, 'MN-012-OP', 'Renault', 'Zoé', 'Bleu', 2022, 29000, 'Électrique', 45.00, 1),
(5, 'QR-345-ST', 'Peugeot', '308', 'Gris', 2020, 74000, 'Diesel', 42.50, 1);

INSERT INTO `clients` (`id_client`, `nom`, `prenom`, `date_naissance`, `email`, `telephone`, `ville`, `numero_permis`, `date_permis`) VALUES
(1, 'Benali', 'Karim', '1990-04-12', 'k.benali@exemple.fr', '0601020304', 'Paris', '12AB34567', '2010-06-20'),
(2, 'Martin', 'Sophie', '1985-09-30', 's.martin@exemple.fr', '0611223344', 'Versailles', '23CD45678', '2005-03-14'),
(3, 'Haddad', 'Yasmine', '1998-01-15', 'y.haddad@exemple.fr', '0622334455', 'Nanterre', '34EF56789', '2017-09-02'),
(4, 'Dubois', 'Lucas', '2001-07-08', 'l.dubois@exemple.fr', '0633445566', 'Saint-Denis', '45GH67890', '2020-01-27'),
(5, 'Trabelsi', 'Mehdi', '1993-11-22', 'm.trabelsi@exemple.fr', '0644556677', 'Paris', '56IJ78901', '2013-05-10');

INSERT INTO `reparations` (`id_reparation`, `id_voiture`, `date_reparation`, `description`, `cout`, `garage`) VALUES
(1, 2, '2026-02-10', 'Remplacement des plaquettes de frein', 180.00, 'Garage Central'),
(2, 5, '2026-03-18', 'Vidange et changement des filtres', 120.50, 'Garage Central'),
(3, 3, '2026-05-05', 'Remplacement du pare-brise', 450.00, 'Auto Vitre Plus'),
(4, 1, '2026-08-22', 'Changement des quatre pneus', 320.00, 'Pneus Express');

INSERT INTO `locations` (`id_location`, `id_client`, `id_voiture`, `date_debut`, `date_fin`, `km_depart`, `km_retour`, `montant_total`) VALUES
(1, 1, 1, '2026-09-01', '2026-09-05', 37800, 38200, 159.60),
(2, 2, 2, '2026-09-10', '2026-09-17', 51200, 51900, 245.00),
(3, 3, 4, '2026-10-02', '2026-10-04', 28500, 28800, 90.00),
(4, 4, 3, '2026-11-14', '2026-11-21', 21000, NULL, 483.00),
(5, 1, 5, '2026-10-20', '2026-10-23', 73500, 73900, 127.50);

-- ------------------------------------------------------------
-- Relations (intégrité référentielle)
-- ------------------------------------------------------------

ALTER TABLE `reparations`
  ADD CONSTRAINT `reparations_ibfk_1` FOREIGN KEY (`id_voiture`) REFERENCES `voitures` (`id_voiture`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `locations`
  ADD CONSTRAINT `locations_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `clients` (`id_client`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `locations_ibfk_2` FOREIGN KEY (`id_voiture`) REFERENCES `voitures` (`id_voiture`) ON DELETE RESTRICT ON UPDATE CASCADE;
