CREATE DATABASE IF NOT EXISTS bibliotheque;
USE bibliotheque;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS EMPRUNT;
DROP TABLE IF EXISTS AUTEUR_OUVRAGE;
DROP TABLE IF EXISTS MEMBRE;
DROP TABLE IF EXISTS OUVRAGE;
DROP TABLE IF EXISTS AUTEUR;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE AUTEUR (
    id INT PRIMARY KEY,
    nom VARCHAR(100)
);

CREATE TABLE OUVRAGE (
    id INT PRIMARY KEY,
    titre VARCHAR(200),
    disponible BOOLEAN,
    annee_publication INT
);

CREATE TABLE AUTEUR_OUVRAGE (
    id_auteur INT,
    id_ouvrage INT
);

CREATE TABLE MEMBRE (
    id INT PRIMARY KEY,
    nom VARCHAR(100),
    date_inscription DATE
);

CREATE TABLE EMPRUNT (
    id INT PRIMARY KEY,
    id_membre INT,
    id_ouvrage INT,
    date_emprunt DATE,
    date_retour DATE
);

INSERT INTO AUTEUR (id, nom) VALUES
(1,'AUTEUR1'),(2,'AUTEUR2'),(3,'AUTEUR3'),(4,'AUTEUR4'),(5,'AUTEUR5'),
(6,'AUTEUR6'),(7,'AUTEUR7'),(8,'AUTEUR8'),(9,'AUTEUR9'),(10,'AUTEUR10');

INSERT INTO OUVRAGE (id, titre, disponible, annee_publication) VALUES
(1,'LIVRE1',TRUE,1862),(2,'LIVRE2',TRUE,1947),(3,'LIVRE3',FALSE,1973),(4,'LIVRE4',TRUE,1987),
(5,'LIVRE5',TRUE,1885),(6,'LIVRE6',TRUE,1949),(7,'LIVRE7',FALSE,1943),(8,'LIVRE8',TRUE,2010),
(9,'LIVRE9',TRUE,2012),(10,'LIVRE10',TRUE,2015),(11,'LIVRE11',TRUE,1995),(12,'LIVRE12',FALSE,1970),
(13,'LIVRE13',TRUE,2005),(14,'LIVRE14',TRUE,2008),(15,'LIVRE15',FALSE,2001),(16,'LIVRE16',TRUE,1990),
(17,'LIVRE17',TRUE,1857),(18,'LIVRE18',FALSE,1942),(19,'LIVRE19',TRUE,1971),(20,'LIVRE20',FALSE,1945);

INSERT INTO AUTEUR_OUVRAGE (id_auteur, id_ouvrage) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),
(1,11),(2,12),(3,13),(4,14),(5,15),(6,16),(7,17),(8,18),(9,19),(10,20),
(2,1),(3,5),(4,8),(5,12);

INSERT INTO MEMBRE (id, nom, date_inscription) VALUES
(1,'MEMBRE1','2025-09-01'),(2,'MEMBRE2','2025-09-03'),(3,'MEMBRE3','2025-09-10'),
(4,'MEMBRE4','2025-09-15'),(5,'MEMBRE5','2025-10-01'),(6,'MEMBRE6','2025-10-05'),
(7,'MEMBRE7','2025-10-12'),(8,'MEMBRE8','2025-11-02'),(9,'MEMBRE9','2025-11-10'),
(10,'MEMBRE10','2025-12-01');

INSERT INTO EMPRUNT (id, id_membre, id_ouvrage, date_emprunt, date_retour) VALUES
(1,1,1,'2026-01-05','2026-01-19'),(2,2,2,'2026-01-09','2026-01-23'),
(3,3,3,'2026-01-13','2026-01-27'),(4,4,4,'2026-01-17','2026-01-31'),
(5,5,5,'2026-01-21','2026-02-04'),(6,6,6,'2026-01-25','2026-02-08'),
(7,7,7,'2026-01-29','2026-02-12'),(8,8,8,'2026-02-02','2026-02-16'),
(9,9,9,'2026-02-06','2026-02-20'),(10,10,10,'2026-02-10','2026-02-24'),
(11,1,11,'2026-02-14','2026-02-28'),(12,2,12,'2026-02-18','2026-03-04'),
(13,3,13,'2026-02-22','2026-03-08'),(14,4,14,'2026-02-26','2026-03-12'),
(15,5,15,'2026-03-02','2026-03-16'),(16,6,16,'2026-03-06','2026-03-20'),
(17,7,17,'2026-03-10','2026-03-24'),(18,8,18,'2026-03-14','2026-03-28'),
(19,9,19,'2026-03-18','2026-04-01'),(20,10,20,'2026-03-22','2026-04-05'),
(21,1,7,'2026-03-26',NULL),(22,2,8,'2026-03-30','2026-04-13'),
(23,3,9,'2026-04-03','2026-04-17'),(24,4,10,'2026-04-07','2026-04-21'),
(25,5,11,'2026-04-11','2026-04-25'),(26,6,12,'2026-04-15',NULL),
(27,7,13,'2026-04-19','2026-05-03'),(28,8,14,'2026-04-23','2026-05-07'),
(29,9,15,'2026-04-27',NULL),(30,10,16,'2026-05-01','2026-05-15'),
(31,1,17,'2026-05-05','2026-05-19'),(32,2,18,'2026-05-09',NULL),
(33,3,19,'2026-05-13','2026-05-27'),(34,4,20,'2026-05-17',NULL),
(35,5,1,'2026-05-21','2026-06-04'),(36,6,2,'2026-05-25','2026-06-08'),
(37,7,3,'2026-05-29',NULL),(38,8,4,'2026-06-02','2026-06-16'),
(39,9,5,'2026-06-06','2026-06-20'),(40,10,6,'2026-06-10','2026-06-24'),
(41,1,1,'2026-06-14','2026-06-28'),(42,2,2,'2026-06-18','2026-07-02'),
(43,3,4,'2026-06-22','2026-07-06'),(44,4,5,'2026-06-26','2026-07-10'),
(45,5,6,'2026-06-30','2026-07-14'),(46,6,8,'2026-07-04','2026-07-18'),
(47,7,9,'2026-07-08','2026-07-22'),(48,8,10,'2026-07-12','2026-07-26'),
(49,9,11,'2026-07-16','2026-07-30'),(50,10,13,'2026-07-20','2026-08-03');

SELECT 'AUTEUR' AS t, COUNT(*) AS total FROM AUTEUR
UNION ALL SELECT 'OUVRAGE', COUNT(*) FROM OUVRAGE
UNION ALL SELECT 'AUTEUR_OUVRAGE', COUNT(*) FROM AUTEUR_OUVRAGE
UNION ALL SELECT 'MEMBRE', COUNT(*) FROM MEMBRE
UNION ALL SELECT 'EMPRUNT', COUNT(*) FROM EMPRUNT;
-- Compte tous les emprunts
SELECT COUNT(*) AS total_emprunts FROM EMPRUNT;

-- Compte uniquement les emprunts avec une date de retour non nulle
SELECT COUNT(date_retour) AS emprunts_retournes FROM EMPRUNT;
-- Exemple fictif : somme des retards (en jours) si une colonne 'datediff' existait
SELECT SUM(DATEDIFF(date_retour, date_emprunt)) AS total_jours_emprunt
FROM EMPRUNT
WHERE date_retour IS NOT NULL;
-- Année moyenne de publication des ouvrages
SELECT AVG(annee_publication) AS annee_moyenne FROM OUVRAGE;
SELECT MIN(annee_publication) AS annee_min, MAX(annee_publication) AS annee_max
FROM OUVRAGE;
SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
ORDER BY nombre_ouvrages DESC;
SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
HAVING COUNT(o.id) > 2
ORDER BY nombre_ouvrages DESC;
-- Membres ayant emprunté plus de 3 ouvrages disponibles actuellement
SELECT m.nom AS membre, COUNT(e.id) AS nb_emprunts
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
JOIN OUVRAGE o ON e.id_ouvrage = o.id
WHERE o.disponible = TRUE
GROUP BY m.nom
HAVING COUNT(e.id) > 3;
SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts
FROM EMPRUNT e
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;

SET SQL_SAFE_UPDATES = 0;

ALTER TABLE OUVRAGE ADD COLUMN categorie VARCHAR(30);

UPDATE OUVRAGE SET categorie = 'Roman'        WHERE id IN (1,2,3,4,5,6,7);
UPDATE OUVRAGE SET categorie = 'Informatique' WHERE id IN (8,9,10);
UPDATE OUVRAGE SET categorie = 'Histoire'     WHERE id IN (11,12);
UPDATE OUVRAGE SET categorie = 'Science'      WHERE id IN (13,14,15);
UPDATE OUVRAGE SET categorie = 'Poesie'       WHERE id IN (16,17);
UPDATE OUVRAGE SET categorie = 'Philosophie'  WHERE id IN (18,19,20);

SELECT id, titre, categorie FROM OUVRAGE;
SELECT 
  m.nom AS membre,
  SUM(CASE WHEN e.date_retour IS NULL THEN 1 ELSE 0 END) AS emprunts_en_cours,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS emprunts_retournes
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom;
SELECT 
  o.titre,
  COUNT(e.id) AS nb_emprunts
FROM OUVRAGE o
JOIN EMPRUNT e ON o.id = e.id_ouvrage
GROUP BY o.titre
HAVING COUNT(e.id) > (
  SELECT AVG(nb) FROM (
    SELECT COUNT(*) AS nb
    FROM EMPRUNT
    GROUP BY id_ouvrage
  ) AS stats
);
SELECT 
  m.nom,
  COUNT(e.id) AS nb_emprunts
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom
HAVING COUNT(e.id) > (
  SELECT COUNT(*) / COUNT(DISTINCT id_membre)
  FROM EMPRUNT
);
WITH stats_emprunts AS (
  SELECT 
    id_ouvrage,
    COUNT(*) AS nb_emprunts
  FROM EMPRUNT
  GROUP BY id_ouvrage
)
SELECT 
  o.titre,
  s.nb_emprunts
FROM stats_emprunts s
JOIN OUVRAGE o ON s.id_ouvrage = o.id
WHERE s.nb_emprunts > (SELECT AVG(nb_emprunts) FROM stats_emprunts)
ORDER BY s.nb_emprunts DESC;
-- Fonctions d'agrégation avancées
-- COUNT(DISTINCT)
-- Nombre de membres distincts ayant emprunté
SELECT COUNT(DISTINCT id_membre) AS nb_membres_actifs
FROM EMPRUNT;
-- SUM et AVG avec conditions (via CASE)
SELECT 
  EXTRACT(YEAR FROM date_emprunt) AS annee,
  SUM(CASE WHEN date_retour IS NULL THEN 1 ELSE 0 END) AS non_retournes,
  AVG(CASE WHEN date_retour IS NOT NULL THEN 
      (date_retour - date_emprunt) 
    ELSE NULL END) AS duree_moyenne_retour
FROM EMPRUNT
GROUP BY EXTRACT(YEAR FROM date_emprunt);
-- MIN et MAX sur des dates
SELECT 
  MIN(date_emprunt) AS premier_emprunt,
  MAX(date_emprunt) AS dernier_emprunt,
  (MAX(date_emprunt) - MIN(date_emprunt)) AS duree_activite_jours
FROM EMPRUNT;
-- GROUPING SETS et CUBE : équivalent MySQL avec UNION ALL (un GROUP BY par niveau d'agrégation)
SELECT categorie, NULL AS annee_publication, COUNT(*) AS nb_ouvrages
FROM OUVRAGE GROUP BY categorie
UNION ALL
SELECT NULL, annee_publication, COUNT(*)
FROM OUVRAGE GROUP BY annee_publication
UNION ALL
SELECT categorie, annee_publication, COUNT(*)
FROM OUVRAGE GROUP BY categorie, annee_publication
UNION ALL
SELECT NULL, NULL, COUNT(*)
FROM OUVRAGE;
