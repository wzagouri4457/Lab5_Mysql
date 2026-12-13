USE bibliotheque;
SET SQL_SAFE_UPDATES = 0;

UPDATE EMPRUNT
SET date_emprunt = DATE_SUB(date_emprunt, INTERVAL 3 YEAR),
    date_retour  = DATE_SUB(date_retour,  INTERVAL 3 YEAR);

SELECT COUNT(*), MIN(date_emprunt), MAX(date_emprunt) FROM EMPRUNT;
-- Étape 1 : nombre d'emprunts par mois
SELECT
  EXTRACT(YEAR FROM date_emprunt)  AS annee,
  EXTRACT(MONTH FROM date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts
FROM EMPRUNT
WHERE EXTRACT(YEAR FROM date_emprunt) = 2023
GROUP BY EXTRACT(YEAR FROM date_emprunt), EXTRACT(MONTH FROM date_emprunt)
ORDER BY annee, mois;
-- Étape 1 : nombre de retours par mois (mois de date_retour)
SELECT
  EXTRACT(YEAR FROM date_retour)  AS annee,
  EXTRACT(MONTH FROM date_retour) AS mois,
  COUNT(date_retour) AS nb_retours
FROM EMPRUNT
WHERE date_retour IS NOT NULL
  AND EXTRACT(YEAR FROM date_retour) = 2023
GROUP BY EXTRACT(YEAR FROM date_retour), EXTRACT(MONTH FROM date_retour)
ORDER BY annee, mois;
-- Étape 1 : taux de disponibilité des ouvrages
SELECT
  COUNT(*) AS total_ouvrages,
  SUM(CASE WHEN disponible THEN 1 ELSE 0 END) AS nb_disponibles,
  ROUND(SUM(CASE WHEN disponible THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS taux_disponibilite
FROM OUVRAGE;
-- Étape 2 : Construire la requête principale
SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours
FROM EMPRUNT e
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;
-- Étape 3 : Ajouter le taux de disponibilité
WITH disponibilite AS (
  SELECT 
    COUNT(*) AS total_ouvrages,
    SUM(CASE WHEN disponible THEN 1 ELSE 0 END) AS nb_disponibles
  FROM OUVRAGE
)
SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours,
  d.total_ouvrages,
  d.nb_disponibles,
  ROUND(d.nb_disponibles * 100.0 / d.total_ouvrages, 2) AS taux_disponibilite
FROM EMPRUNT e
CROSS JOIN disponibilite d
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt),
  d.total_ouvrages,
  d.nb_disponibles
ORDER BY annee, mois;
