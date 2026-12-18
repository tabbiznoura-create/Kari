-- 1.Quels véhicules sont disponibles aujourd'hui ?
SELECT v.*
FROM voiture v
WHERE NOT EXISTS (
    SELECT 1
    FROM reservation r
    WHERE r.immatriculation = v.immatriculation
      AND r.status != 'annulee'
      AND CURDATE() >= r.date_emprunt
      AND CURDATE() < r.date_retour
);


-- 2.Quelles sont les réservations d'un client avec le modèle et l'immatriculation du véhicule ?
SELECT r.id_reservation, r.date_emprunt, r.date_retour,
       v.modele, v.immatriculation
FROM reservation r
JOIN voiture v
ON r.immatriculation = v.immatriculation
WHERE r.id_client = 1;


-- 3.Quel est le chiffre d'affaires réalisé par mois ?
SELECT YEAR(p.date_paiement) AS annee,
       MONTH(p.date_paiement) AS mois,
       SUM(p.montant) AS chiffre_affaires
FROM paiement p
GROUP BY YEAR(p.date_paiement), MONTH(p.date_paiement)
ORDER BY annee, mois;


-- 4.Quels clients n'ont jamais effectué de réservation ?
SELECT c.id_client, c.nom, c.prenom
FROM client c
LEFT JOIN reservation r
ON c.id_client = r.id_client
WHERE r.id_reservation IS NULL;


-- 5.Quels véhicules ont un prix journalier supérieur au prix moyen ?
SELECT *
FROM voiture
WHERE prix_jour > (
    SELECT AVG(prix_jour)
    FROM voiture
);


-- 6)Combien de réservations existe-t-il pour chaque statut ?
SELECT status, COUNT(id_reservation) AS NB_reservation
FROM reservation
GROUP BY status;

--7)Quels sont les clients qui ont plus de 2 réservations ?
SELECT c.id_client, c.nom, c.prenom,
       COUNT(r.id_reservation) AS NB_reservations
FROM client c
JOIN reservation r
ON c.id_client = r.id_client
GROUP BY c.id_client, c.nom, c.prenom
HAVING COUNT(r.id_reservation) > 2;

-- 8) Quel est le total encaissé pour chaque véhicule ?
SELECT v.immatriculation, v.marque, v.modele,
       SUM(p.montant) AS total_encaisse
FROM voiture v
JOIN reservation r
ON v.immatriculation = r.immatriculation
JOIN paiement p
ON r.id_reservation = p.id_reservation
GROUP BY v.immatriculation, v.marque, v.modele;


--9)Quels entretiens sont prévus dans les 30 prochains jours ?
SELECT *
FROM entretien
WHERE date_prévue BETWEEN CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);


--10)Quels sont les 3 véhicules les plus loués ?
SELECT v.immatriculation, v.marque, v.modele,
       COUNT(r.id_reservation) AS NB_locations
FROM voiture v
JOIN reservation r
ON v.immatriculation = r.immatriculation
GROUP BY v.immatriculation, v.marque, v.modele
ORDER BY NB_locations DESC
LIMIT 3;