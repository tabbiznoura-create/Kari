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