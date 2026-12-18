# Kraya — base de données de location de voitures

> Brief 8 · Sprint 4 · *Noura TABBIZ* · *17/12/2026*

## 1. Présentation

Kraya est une agence de location de voitures qui souhaite remplacer la gestion manuelle des réservations par une base de données fiable et organisée.
Ce projet permet de centraliser les informations des clients, des véhicules, des réservations, des paiements et des entretiens.
Ce dépôt contient le modèle relationnel (ERD), les scripts SQL de création et de remplissage de la base de données, ainsi que les requêtes métier.

## 2. Installation

SGBD choisi : MySQL 26.10.0

Prérequis

MySQL Server installé.

MySQL accessible depuis le terminal.

Exécution des scripts

Les commandes suivantes sont à exécuter dans PowerShell, depuis le dossier du projet.

# 1. Créer la base de données et les tables
mysql -u root -p < schema.sql

# 2. Insérer les données initiales
mysql -u root -p kari < seed.sql

# 3. Exécuter les requês SQL
mysql -u root -p kari < queries.sql

## 3. Modélisation

### Entités et attributs

| Entité      | Attributs principaux                                      | Clé primaire     |
|-------------|-----------------------------------------------------------|------------------|
| client      | nom, prenom, telephone, email                             | id_client        |
| voiture     | immatriculation, marque, modele, prix_jour                 | immatriculation  |
| reservation | date_emprunt, date_retour, id_client, immatriculation, prix_jour, caution, status | id_reservation |
| paiement    | montant, mode_paiement, id_reservation                     | id_paiement      |
| entretien   | date_prevue, date_realisation, cout, immatriculation      | id_entretien     |

### Relations et cardinalités

|Relation	                  |Cardinalité	|Clé étrangère
|client → reservation	      |1:N	        |reservation.id_client
|voiture → reservation	    |1:N	        |reservation.immatriculation
|reservation → paiement	    |1:N	        |paiement.id_reservation
|voiture → entretien      	|1:N	        |entretien.immatriculation

### ERD

![ERD](/data/docs/ERD.png)

*Si une relation N:N apparaît entre client et véhicule, expliquez ici le rôle de la table pivot.*

## 4. Choix de modélisation (au moins 3, justifiés)

1. **Choix :** Clé étrangère **Pourquoi :** j'ai ajouté id_client dans la table "reeservation" comme clé étrangère pour relier chaque réservation au client concerné

2. **Choix :** Contrainte CHECK **Pourquoi :** j'ai ajoutée la contrainte CHECK (prix_jour > 0) dans la table Voiture pour garentir que le prix de location par jour soit toujeur positif.

3. **Choix :** absence des table pivot **Pourquoi :** j'ai pas créé de table pivot, car les relations identifiées entre mes entités ne nécessitent pas de relation (N:N)

4. **Suppression des paiements:**

La clé étrangère entre paiement et reservation utilise ON DELETE CASCADE. Si une réservation est supprimée, ses paiements associés sont également supprimés, conformément à RG-15.

5. Prévention des réservations qui se chevauchent

La règle RG-12 est vérifiée avec une requête SQL de contrôle, car une simple contrainte CHECK ne suffit pas pour comparer les périodes de plusieurs réservations.

 SELECT
    r1.immatriculation,
    r1.id_reservation AS reservation_1,
    r2.id_reservation AS reservation_2
FROM reservation r1
JOIN reservation r2
    ON r1.immatriculation = r2.immatriculation
    AND r1.id_reservation < r2.id_reservation
WHERE r1.status <> 'annulee'
  AND r2.status <> 'annulee'
  AND r1.date_debut < r2.date_retour
  AND r2.date_debut < r1.date_retour;

  gaund il y a une retour de 'set Empty' donc il n y a pas de chevauchent selon cette condition. 


## 5. Contraintes d'intégrité

| Table       | Contrainte                         | Type   | Règle       |
|-------------|------------------------------------|--------|-------------|
| client      | id_client                          | PK     | Identification client |
| client      | telephone                          | UNIQUE | RG-01       |
| voiture     | immatriculation                    | PK     | RG-03       |
| voiture     | prix_jour                           | CHECK  | RG-04       |
| reservation | id_reservation                     | PK     | Identification réservation |
| reservation | id_client                          | FK     | RG-06       |
| reservation | immatriculation                    | FK     | RG-06       |
| reservation | date_retour > date_emprunt         | CHECK  | RG-07       |
| reservation | prix_jour                          | CHECK  | RG-08       |
| reservation | caution                            | CHECK  | RG-09       |
| reservation | status                             | DEFAULT| RG-10       |
| reservation | id_client + date_emprunt           | UNIQUE | RG-11       |
| paiement    | id_reservation                     | FK     | RG-13, RG-15 |
| paiement    | montant > 0                        | CHECK  | RG-14       |
| entretien   | immatriculation                    | FK     | RG-17       |
| entretien   | cout >= 0                          | CHECK  | RG-18       |



**Suppression d'un véhicule référencé :** refusée (`ON DELETE RESTRICT`).
La suppression d'un véhicule lié à une réservation est refusée afin de préserver l'historique des locations et d'éviter la perte des données.

## 6. Nettoyage des données brutes

| Fichier | Anomalie repérée | Décision (corrigée / écartée) | Justification |
|---|---|---|---|
| | | | |

## 7. Jeu d'essai

| Table | Nombre de lignes |
|---|---|
| client      | 8|
| vehicule    | 6|
| reservation |20|
| paiement    |12|
| entretien   | |

**Tests d'erreur provoqués :**
- Insertion d'une immatriculation en double → 
message d'erreur obtenu : ERROR 1062 (23000): Duplicate entry '12355-A-1' for key 'voiture.PRIMARY' 
 ![message d'erreur](/data/docs/msg%20erreur.png)
- Suppression d'une ligne référencée → *
comportement obtenu: suppression refusée 
![ERD](/data/docs/suppression.png)*

## 8. Requêtes métier

| N° | Question métier | Notions SQL utilisées |
|---|---|---|
| 1 | Véhicules disponibles aujourd'hui |WHERE, NOT EXISTS|
| 2 | Réservations d'un client (modèle, immatriculation) |JOIN, WHERE |
| 3 | Chiffre d'affaires par mois |JOIN, SUM, GROUP BY, MONTH |
| 4 | Clients sans réservation | LEFT JOIN , IS NULL|
| 5 | Véhicules au-dessus du prix moyen | AVG |
| 6 | Réservations par statut | GROUP BY, COUNT |
| 7 | Clients avec plus de 2 réservations | HAVING, GROUP BY, COUNT |
| 8 | Total encaissé par véhicule | JOIN, SUM, GROUP BY|
| 9 | Entretiens prévus dans 30 jours | CURDATE(), DATE_ADD, BETWEEN |
| 10 | Top 3 des véhicules les plus loués | LIMIT, GROUP BY, COUNT, ORDER by, LIMIT |

## 9. Difficultés rencontrées

* Utilisation de deux alias `r1` et `r2` pour comparer les périodes de réservation. 
 → recherche effectuée → Pour éviter de comparer la réservation 1 avec elle-même, et éviter de comparer deux fois (1 avec 2, puis 2 avec 1) j'ai utilise SELF JOIN = joindre une table avec elle-même pour comparer ses lignes entre elles.*

## 10. Captures

 ![ERD](data/docs/ERD.png)

 ![Résultats des requêtes](data/docs/resultat-de-requete.png)

  ![message d'erreur](/data/docs/msg%20erreur.png)
