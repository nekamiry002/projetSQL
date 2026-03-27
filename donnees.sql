INSERT INTO etudiant (nom, prenom, email, date_naissance) VALUES
('Dupont', 'Alice', 'alice.dupont@email.com', '1998-05-14'),
('Martin', 'Lucas', 'lucas.martin@email.com', '1999-11-02'),
('Bernard', 'Emma', 'emma.bernard@email.com', '2000-01-20'),
('Robert', 'Thomas', 'thomas.robert@email.com', '1997-08-30'),
('Richard', 'Léa', 'lea.richard@email.com', '2001-04-12');

INSERT INTO formation (nom, description, niveau) VALUES
('Développeur Data', 'Formation spécialisée en gestion des données et IA', 'Bac+5'),
('Concepteur Logiciel', 'Formation en ingénierie logicielle et développement web', 'Bac+3'),
('Administrateur Systèmes', 'Formation en infrastructure et sécurité', 'Bac+3');

INSERT INTO module (nom, description, duree_prevue) VALUES
('SQL Avancé', 'Maîtrise du langage SQL', 30),
('NoSQL Introduction', 'Découverte des bases orientées documents et graphes', 20),
('Python pour la Data', 'Analyse de données avec Python', 40),
('Développement Web', 'Création de sites avec HTML/CSS/JS', 50),
('Administration Linux', 'Gestion de serveurs Linux', 35);

INSERT INTO intervenant (nom, prenom, email, specialite) VALUES
('Durand', 'Pierre', 'pierre.durand@email.com', 'Bases de données'),
('Leroy', 'Sophie', 'sophie.leroy@email.com', 'Développement Web'),
('Moreau', 'Jean', 'jean.moreau@email.com', 'Systèmes et Réseaux');

INSERT INTO formation_module (id_formation, id_module, coefficient) VALUES
(1, 1, 3),
(1, 2, 2),
(1, 3, 4),
(2, 1, 2),
(2, 4, 4),
(3, 5, 3);

INSERT INTO inscription (id_etudiant, id_formation, annee, date_inscription, statut) VALUES
(1, 1, 2024, '2023-09-01', 'en cours'),
(2, 1, 2024, '2023-09-02', 'réussite'),
(3, 2, 2024, '2023-09-03', 'échec'),
(4, 2, 2024, '2023-09-05', 'en cours'),
(5, 1, 2024, '2023-09-10', 'en cours');

INSERT INTO intervention (id_intervenant, id_module, annee) VALUES
(1, 1, 2024),
(1, 2, 2024),
(2, 4, 2024),
(3, 5, 2024);

INSERT INTO resultat_module (id_etudiant, id_module, id_formation, annee, note, date_evaluation, duree_suivie) VALUES
(1, 1, 1, 2024, 15.5, '2024-01-15', 30),
(1, 2, 1, 2024, 14.0, '2024-02-20', 20),
(1, 3, 1, 2024, NULL, NULL, 15); 

INSERT INTO resultat_module (id_etudiant, id_module, id_formation, annee, note, date_evaluation, duree_suivie) VALUES
(2, 1, 1, 2024, 18.0, '2024-01-15', 30),
(2, 2, 1, 2024, 16.5, '2024-02-20', 20),
(2, 3, 1, 2024, 17.0, '2024-03-10', 40);

INSERT INTO resultat_module (id_etudiant, id_module, id_formation, annee, note, date_evaluation, duree_suivie) VALUES
(3, 1, 2, 2024, 8.0, '2024-01-15', 25),
(3, 4, 2, 2024, 9.5, '2024-03-05', 45);

INSERT INTO resultat_module (id_etudiant, id_module, id_formation, annee, note, date_evaluation, duree_suivie) VALUES
(4, 1, 2, 2024, 12.0, '2024-01-15', 30);
