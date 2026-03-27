CREATE TABLE etudiant (
    id_etudiant SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    date_naissance DATE
);

CREATE TABLE formation (
    id_formation SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    description TEXT,
    niveau VARCHAR(50)
);

CREATE TABLE module (
    id_module SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    description TEXT,
    duree_prevue INT NOT NULL
);

CREATE TABLE intervenant (
    id_intervenant SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    specialite VARCHAR(150)
);

CREATE TABLE inscription (
    id_etudiant INT REFERENCES etudiant(id_etudiant) ON DELETE CASCADE,
    id_formation INT REFERENCES formation(id_formation) ON DELETE CASCADE,
    annee INT NOT NULL,
    date_inscription DATE DEFAULT CURRENT_DATE,
    statut VARCHAR(50) CHECK (statut IN ('en cours', 'échec', 'réussite')),
    PRIMARY KEY (id_etudiant, id_formation, annee)
);

CREATE TABLE formation_module (
    id_formation INT REFERENCES formation(id_formation) ON DELETE CASCADE,
    id_module INT REFERENCES module(id_module) ON DELETE CASCADE,
    coefficient INT DEFAULT 1,
    PRIMARY KEY (id_formation, id_module)
);

CREATE TABLE intervention (
    id_intervenant INT REFERENCES intervenant(id_intervenant) ON DELETE CASCADE,
    id_module INT REFERENCES module(id_module) ON DELETE CASCADE,
    annee INT NOT NULL,
    PRIMARY KEY (id_intervenant, id_module, annee)
);

CREATE TABLE resultat_module (
    id_etudiant INT,
    id_module INT REFERENCES module(id_module) ON DELETE CASCADE,
    id_formation INT,
    annee INT,
    note DECIMAL(4,2) CHECK (note >= 0 AND note <= 20),
    date_evaluation DATE,
    duree_suivie INT NOT NULL,
    PRIMARY KEY (id_etudiant, id_module, id_formation, annee),
    FOREIGN KEY (id_etudiant, id_formation, annee) REFERENCES inscription(id_etudiant, id_formation, annee) ON DELETE CASCADE
);
