USE bibliotheque;
-- Index sur la date d'emprunt pour les filtres temporels
CREATE INDEX idx_emprunt_date ON EMPRUNT(date_emprunt);

-- Index composite pour les agrégations par membre et date
CREATE INDEX idx_emprunt_membre_date ON EMPRUNT(id_membre, date_emprunt);
-- Moins performant : fonction sur la colonne
SELECT COUNT(*) AS nb_emprunts
FROM EMPRUNT
WHERE EXTRACT(YEAR FROM date_emprunt) = 2023;

-- Plus performant : plage de dates
SELECT COUNT(*) AS nb_emprunts
FROM EMPRUNT
WHERE date_emprunt >= '2023-01-01' AND date_emprunt < '2024-01-01';
EXPLAIN ANALYZE
SELECT m.nom, COUNT(e.id)
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom;
-- Étape 1 : Agréger par jour
WITH agr_jour AS (
  SELECT DATE(date_emprunt) AS jour, COUNT(*) AS nb
  FROM EMPRUNT
  GROUP BY DATE(date_emprunt)
)
-- Étape 2 : Agréger par mois
SELECT EXTRACT(MONTH FROM jour) AS mois, SUM(nb) AS total
FROM agr_jour
GROUP BY EXTRACT(MONTH FROM jour)
ORDER BY mois;