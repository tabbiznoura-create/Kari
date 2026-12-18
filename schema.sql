
CREATE DATABASE IF NOT EXISTS kari;


USE kari;


CREATE TABLE client (
    id_client INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL
);

CREATE TABLE voiture (
    immatriculation VARCHAR(20) PRIMARY KEY,
    marque VARCHAR(50) NOT NULL
);

CREATE TABLE reservation (
    id_reservation INT PRIMARY KEY AUTO_INCREMENT,
    date_debut DATE NOT NULL,
    date_retour DATE NOT NULL,
    id_client INT NOT NULL,
    immatriculation VARCHAR(20) NOT NULL,

    UNIQUE (id_client, date_debut),

    CHECK (date_retour >= date_debut),

    FOREIGN KEY (id_client)
        REFERENCES client(id_client),

    FOREIGN KEY (immatriculation)
        REFERENCES voiture(immatriculation)
);

CREATE TABLE paiement (
    id_paiement INT PRIMARY KEY AUTO_INCREMENT,
    montant DECIMAL(10,2) NOT NULL CHECK (montant >= 0),
    mode_paiement ENUM('especes', 'carte', 'virement') NOT NULL,
    id_reservation INT NOT NULL,

    FOREIGN KEY (id_reservation)
        REFERENCES reservation(id_reservation)
);

CREATE TABLE entretien (
    id_entretien INT PRIMARY KEY AUTO_INCREMENT,
    date_prevue DATE NOT NULL,
    date_realisation DATE,
    cout DECIMAL(10,2) CHECK (cout >= 0),
    immatriculation VARCHAR(20) NOT NULL,

    CHECK (
        date_realisation IS NULL
        OR date_realisation >= date_prevue
    ),

    FOREIGN KEY (immatriculation)
        REFERENCES voiture(immatriculation)
);
