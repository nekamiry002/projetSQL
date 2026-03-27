
CREATE ROLE admin_db WITH SUPERUSER LOGIN PASSWORD 'MotDePasseAdminSecurise!';
CREATE ROLE gestionnaire WITH nologin;
CREATE ROLE intervenant_user WITH nologin;

CREATE USER alice_gestionnaire WITH LOGIN PASSWORD 'alice123';
CREATE USER pierre_intervenant WITH LOGIN PASSWORD 'pierre123';

GRANT gestionnaire TO alice_gestionnaire;
GRANT intervenant_user TO pierre_intervenant;

GRANT SELECT, INSERT, UPDATE, DELETE ON etudiant, formation, module, intervenant, inscription, formation_module, intervention, resultat_module TO gestionnaire;

GRANT SELECT ON etudiant, module, formation, inscription TO intervenant_user;

GRANT SELECT, INSERT, UPDATE ON resultat_module TO intervenant_user;

-- (L'idéal serait d'utiliser des politiques RLS pour qu'un intervenant ne voie/modifie que ses propres élèves).

/*
STRATÉGIE DE SAUVEGARDE :

Sauvegardes Logiques Quotidiennes
Sauvegardes Physiques
Restauration grace aux sauvegardes

*/
