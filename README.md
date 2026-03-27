# PROJET - DÉVELOPPEMENT SQL & NoSQL

## 1. Choix de conception
Pour répondre aux besoins de l'organisme de formation, nous avons conçu une base de données relationnelle articulée autour des entités principales : **Etudiant**, **Formation**, **Module** et **Intervenant**. 
- Les inscriptions relient les étudiants aux formations.
- Les notes relient les étudiants aux modules suivis pour une formation précise.
- Les associations many to many ont été traduites en tables de liaison.

## 2. Logique des requêtes
Le projet est divisé en deux:
- **Exploitation (`requetes_exploitation.sql`)** : Des requêtes classiques. Elles permettent par exemple d'afficher le suivi d'un étudiant, quels modules composent une formation, ou de repérer les modules sans professeur attribué.
- **Analyse (`requetes_analyse.sql`)** : Des requêtes plus poussées pour générer des statistiques. Cela permet de générer des moyennes de classe, de classer les élèves, ou d'identifier des taux d'échec élevés.

## 3. Instructions d'exécution
Pour visualiser le travail et exécuter les scripts, vous devez procéder dans cet ordre précis en utilisant votre outil PostgreSQL (ex: pgAdmin) :

1. **Création de la structure** : Ouvrez et exécutez le script `creation.sql`. 
2. **Peuplement de la base** : Exécutez ensuite le script `donnees.sql`. 
3. **Tester l'Exploitation** : Exécutez `requetes_exploitation.sql`.
4. **Tester l'Analyse** : Exécutez `requetes_analyse.sql`.
Le fichier `securite_sauvegarde.sql` est de la documentation.