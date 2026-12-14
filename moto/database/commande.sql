CREATE TABLE moto (
    id              NUMBER PRIMARY KEY,
    immatriculation VARCHAR(200) NOT NULL
);

CREATE TABLE livreur (
    id  NUMBER PRIMARY KEY,
    nom VARCHAR(200) NOT NULL
);

CREATE TABLE depot (
    id  NUMBER PRIMARY KEY,
    nom VARCHAR(200) NOT NULL
);

CREATE TABLE zone (
    id  NUMBER PRIMARY KEY,
    nom VARCHAR(200) NOT NULL
);

CREATE TABLE trajet (
    id          NUMBER PRIMARY KEY,
    depot_id    NUMBER REFERENCES depot(id),
    zone_id     NUMBER REFERENCES zone(id),
    distance_km NUMBER
);

CREATE TABLE tournee (
    id         NUMBER PRIMARY KEY,
    moto_id    NUMBER REFERENCES moto(id),
    livreur_id NUMBER REFERENCES livreur(id),
    trajet_id  NUMBER REFERENCES trajet(id),
    date_debut VARCHAR(200),
    date_fin   VARCHAR(200),
    recette    NUMBER,
    carburant  NUMBER
);

CREATE TABLE panne (
    id         NUMBER PRIMARY KEY,
    moto_id    NUMBER REFERENCES moto(id),
    date_debut VARCHAR(200),
    date_fin   VARCHAR(200)
);

CREATE TABLE versement_minimum (
    id         NUMBER PRIMARY KEY,
    moto_id    NUMBER REFERENCES moto(id),
    date_effet VARCHAR(200),
    montant    NUMBER
);

CREATE TABLE parametre_salaire (
    id         NUMBER PRIMARY KEY,
    date_effet VARCHAR(200),
    taux_haut  REAL,
    taux_bas   REAL
);