# Kraya — base de données de location de voitures

> Brief 8 · Sprint 4 · *Noura TABBIZ* · *17/12/2026*

## 1. Présentation

*En 3 lignes : le besoin de Kraya et ce que contient ce dépôt.*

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

| Entité | Attributs principaux | Clé primaire |
|---|---|---|
| | | |

### Relations et cardinalités

| Relation | Cardinalité | Clé étrangère |
|---|---|---|
| client → réservation | 1:N | |
| | | |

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

| Table | Contrainte | Type (PK, FK, NOT NULL, UNIQUE, DEFAULT, CHECK) | Règle de gestion |
|reservation |id_reservation|PK|---                                    | ---
| | | | RG-… |
| | | | RG-… |
| | | | RG-… |
| | | | RG-… |
| | | | RG-… |
| | | | RG-… |
| | | | RG-… |

**Suppression d'un véhicule référencé :** *refusée ou en cascade ? Quelle règle, pourquoi ?*

## 6. Nettoyage des données brutes

| Fichier | Anomalie repérée | Décision (corrigée / écartée) | Justification |
|---|---|---|---|
| | | | |

## 7. Jeu d'essai

| Table | Nombre de lignes |
|---|---|
| client | |
| vehicule | |
| reservation | |
| paiement | |
| entretien | |

**Tests d'erreur provoqués :**
- Insertion d'une immatriculation en double → *message d'erreur obtenu + capture*
- Suppression d'une ligne référencée → *comportement obtenu + capture*

## 8. Requêtes métier

| N° | Question métier | Notions SQL utilisées |
|---|---|---|
| 1 | Véhicules disponibles aujourd'hui | |
| 2 | Réservations d'un client (modèle, immatriculation) | |
| 3 | Chiffre d'affaires par mois | |
| 4 | Clients sans réservation | LEFT JOIN |
| 5 | Véhicules au-dessus du prix moyen | |
| 6 | Réservations par statut | GROUP BY |
| 7 | Clients avec plus de 2 réservations | HAVING |
| 8 | Total encaissé par véhicule | |
| 9 | Entretiens prévus dans 30 jours | |
| 10 | Top 3 des véhicules les plus loués | LIMIT |

## 9. Difficultés rencontrées

*Problème → recherche effectuée → solution.*

## 10. Captures

*Résultats de requêtes, messages d'erreur, ERD.*
