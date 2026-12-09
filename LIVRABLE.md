# Git A3 · Contrôle des sauvegardes d’Inscriptions

- Dépôt GitHub public : https://github.com/Sofiane1337/sauvegardes-equipe
- Participant 1 · Nom : Mahmoudi · Prénom : Sofiane · Compte GitHub : Sofiane1337
- Participant 2 · Nom : Kheirddine · Prénom : Saïd · Compte GitHub : said-37100

## Partie 1 · Version figée à 11 h 50

### Q1 · Travail avec l’IA

Sofiane Mahmoudi — J’ai demandé à l’IA de m’aider à ajouter le contrôle de restauration d’Inscriptions en gardant la commande à trois arguments utilisée pour Portail et Connexion. J’ai retenu la comparaison de l’identifiant exact de la sauvegarde. Pour la vérifier, j’ai lancé le contrôle avec restaurations-absentes.tsv. Le fichier contient un OK pour la sauvegarde du 8 décembre, alors que celle à contrôler date du 9. J’ai obtenu STOP avec le code 1. Les tests historiques ont aussi réussi.

### Q2 · Commits et pull request

- **Sofiane Mahmoudi (`Sofiane1337`) — `7862966`.** J’ai ajouté Inscriptions à l’inventaire et modifié le script pour vérifier la restauration de cette sauvegarde. J’ai regroupé ces changements dans un commit pour que l’ajout du service et son contrôle puissent être relus ensemble.
- **Saïd Kheirddine — `44e3f6c` et `526332d`.** Le premier commit ajoute les trois scénarios de test et vérifie le verdict et le code de sortie. Le second renomme la variable `sortie` en `rapport`.
- **Pull request** : https://github.com/Sofiane1337/sauvegardes-equipe/pull/1

### Q3 · Décision de livraison

Prochaine vérification proposée par Sofiane — Je testerais deux restaurations du même identifiant, avec un échec puis une réussite, pour vérifier que le script retient bien l’essai le plus récent.

Décision de Sofiane : GO pour livrer cette version du contrôle. Les trois sauvegardes ont réussi. Le script affiche GO quand la restauration de la bonne sauvegarde a réussi. Il affiche STOP quand la preuve concerne la veille ou quand la restauration a échoué. Les trois résultats correspondent à ce que j’attendais.
Version testée : `a23ce8bd759d4b51dbeac666347da6a639ede77f`

```text
bash tests/test-controle.sh
OK : les deux sauvegardes attendues sont présentes.
OK : un service absent déclenche STOP.
OK : le dernier échec du service déclenche STOP.
Code de sortie : 0

bash tests/test-inscriptions.sh
OK : ok donne GO avec le code 0
OK : absentes donne STOP avec le code 1
OK : echec donne STOP avec le code 1
Code de sortie : 0

bash scripts/verifier-sauvegardes.sh config/services-production.txt journaux/nuit.tsv production journaux/restaurations-ok.tsv
portail : OK (00:50)
connexion : OK (01:07)
inscriptions : OK (01:15)
Restauration inscriptions : OK (INS-20261209-001)
GO : 3/3 sauvegardes OK (production)
Code de sortie : 0

bash scripts/verifier-sauvegardes.sh config/services-production.txt journaux/nuit.tsv production journaux/restaurations-absentes.tsv
portail : OK (00:50)
connexion : OK (01:07)
inscriptions : OK (01:15)
Restauration inscriptions : preuve absente (INS-20261209-001)
STOP : 3/3 sauvegardes OK (production)
Code de sortie : 1

bash scripts/verifier-sauvegardes.sh config/services-production.txt journaux/nuit.tsv production journaux/restaurations-echec.tsv
portail : OK (00:50)
connexion : OK (01:07)
inscriptions : OK (01:15)
Restauration inscriptions : ECHEC (INS-20261209-001)
STOP : 3/3 sauvegardes OK (production)
Code de sortie : 1

```
## Partie 2 · Reprise de notre fonctionnalité

- Version figée `livraison-matin` : [voir le commit du matin](https://github.com/Sofiane1337/sauvegardes-equipe/commit/91ee0d90315df2f28643c715431842a4ba8e8c39). SHA : `91ee0d90315df2f28643c715431842a4ba8e8c39`.
- Branche `incident`, créée depuis `livraison-matin` : [voir la branche incident](https://github.com/Sofiane1337/sauvegardes-equipe/tree/incident).

### Q4 · Hypothèse et reproduction

Nous vérifions si le rapport de garde a retenu un essai réussi en recette pour la même sauvegarde. Pour le vérifier, nous comparons les deux lignes du ticket et rejouons le contrôle du matin sur l’environnement production.

cat journaux/restaurations-ticket.tsv
bash scripts/verifier-sauvegardes.sh config/services-production.txt journaux/nuit.tsv production journaux/restaurations-ticket.tsv
echo "Code de sortie : $?"

### Q5 · Changement repris

Nous sommes repartis du commit du matin 91ee0d9. Le contrôle filtrait déjà les essais de restauration par environnement et par identifiant. Sofiane a ajouté deux tests automatiques : le ticket donne STOP malgré le succès en recette, et le témoin sain donne GO. Commit des tests : SHA_DE_TON_COMMIT.

### Q6 · Décision pour l’équipe de garde

Décision transmise à l’équipe de garde : STOP pour la restauration d’Inscriptions en production. Sur le ticket, le contrôle renvoie STOP (code 1). Pour la sauvegarde INS-20261209-001, l’essai de 03:00 en production a échoué. L’essai réussi à 03:25 concerne la recette. Sur le journal témoin, l’essai de 03:00 en production a réussi pour ce même identifiant : le contrôle renvoie GO (code 0).

État à la remise. Nous avons vérifié les verdicts du contrôle. Saïd a testé séparément l’affichage du rapport avec un exemple GO et un exemple STOP. Il reste à intégrer sa fonction sur la branche incident, puis à rejouer les deux journaux pour vérifier la sortie de la version réunie.

## Vérification finale

- [ ] Notre dépôt GitHub et ses branches s’ouvrent sans connexion.
- [ ] LIVRABLE.md est sur main avec les deux parties et les six réponses.
- [ ] Les SHA, la pull request et les résultats cités sont consultables.
- [ ] La branche du matin pointe toujours sur le SHA figé à 11 h 50.
- [ ] Le dépôt contient seulement des données fictives et des preuves du TP.
- [ ] J’ai envoyé le lien avant 12 h 50 et conservé la référence du formulaire.