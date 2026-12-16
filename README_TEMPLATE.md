# Kraya — base de données de location de voitures

> Brief 8 · Sprint 4 · *Noura TABBIZ* · *17/12/2026*

## 1. Présentation

*En 3 lignes : le besoin de Kraya et ce que contient ce dépôt.*

## 2. Installation

SGBD choisi : *MySQL x.x*

```bash
# commandes pour créer la base puis exécuter les scripts
# ex. mysql -u root -p < schema.sql
#     mysql -u root -p kraya < seed.sql
#     mysql -u root -p kraya < queries.sql
```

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
