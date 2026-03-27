
SELECT 
    (SELECT COUNT(*) FROM etudiant) AS total_etudiants,
    (SELECT COUNT(*) FROM formation) AS total_formations,
    (SELECT COUNT(*) FROM module) AS total_modules;

SELECT f.nom AS formation,
       ROUND(SUM(rm.note * fm.coefficient) / SUM(fm.coefficient), 2) AS moyenne_generale
FROM formation f
JOIN formation_module fm ON f.id_formation = fm.id_formation
JOIN resultat_module rm ON f.id_formation = rm.id_formation AND fm.id_module = rm.id_module
WHERE rm.note IS NOT NULL
GROUP BY f.id_formation, f.nom;

SELECT statut, COUNT(id_etudiant) AS nombre_etudiants
FROM inscription
GROUP BY statut;

SELECT f.nom AS formation, m.nom AS module,
       ROUND(AVG(rm.note), 2) AS moyenne_module
FROM formation f
JOIN formation_module fm ON f.id_formation = fm.id_formation
JOIN module m ON fm.id_module = m.id_module
LEFT JOIN resultat_module rm ON f.id_formation = rm.id_formation AND m.id_module = rm.id_module
WHERE rm.note IS NOT NULL
GROUP BY f.id_formation, f.nom, m.id_module, m.nom
ORDER BY formation, module;

SELECT f.nom AS formation, i.annee, COUNT(i.id_etudiant) AS nombre_inscrits
FROM formation f
JOIN inscription i ON f.id_formation = i.id_formation
GROUP BY f.nom, i.annee
ORDER BY i.annee DESC, f.nom;

SELECT EXTRACT(YEAR FROM date_inscription) AS annee, 
       EXTRACT(MONTH FROM date_inscription) AS mois, 
       COUNT(id_etudiant) AS total_inscriptions
FROM inscription
GROUP BY annee, mois
ORDER BY annee, mois;

WITH MoyennesEtudiants AS (
    SELECT e.id_etudiant, e.nom, e.prenom, AVG(rm.note) AS moyenne
    FROM etudiant e
    JOIN resultat_module rm ON e.id_etudiant = rm.id_etudiant
    WHERE rm.note IS NOT NULL
    GROUP BY e.id_etudiant, e.nom, e.prenom
)
SELECT nom, prenom, ROUND(moyenne, 2) AS moyenne,
       CASE 
           WHEN moyenne >= 16 THEN 'Excellent'
           WHEN moyenne >= 12 THEN 'Bien'
           WHEN moyenne >= 10 THEN 'Moyen'
           ELSE 'Insuffisant'
       END AS categorie_resultat
FROM MoyennesEtudiants
ORDER BY moyenne DESC;

SELECT f.nom AS formation,
       ROUND(SUM(rm.note * fm.coefficient) / SUM(fm.coefficient), 2) AS moyenne
FROM formation f
JOIN formation_module fm ON f.id_formation = fm.id_formation
JOIN resultat_module rm ON f.id_formation = rm.id_formation AND fm.id_module = rm.id_module
WHERE rm.note IS NOT NULL
GROUP BY f.id_formation, f.nom
HAVING SUM(rm.note * fm.coefficient) / SUM(fm.coefficient) < 12.0;

WITH NotesModules AS (
    SELECT id_module, note,
           CASE WHEN note < 10 THEN 1 ELSE 0 END AS est_echoue
    FROM resultat_module
    WHERE note IS NOT NULL
)
SELECT m.nom AS module_a_risque,
       COUNT(nm.note) AS total_evaluations,
       SUM(nm.est_echoue) AS total_echecs,
       ROUND((SUM(nm.est_echoue) * 100.0 / COUNT(nm.note)), 2) AS taux_echec_pourcentage
FROM module m
JOIN NotesModules nm ON m.id_module = nm.id_module
GROUP BY m.id_module, m.nom
HAVING (SUM(nm.est_echoue) * 100.0 / COUNT(nm.note)) > 20.0 
ORDER BY taux_echec_pourcentage DESC;
