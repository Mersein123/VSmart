# Procedure de gestion des incidents

## Declaration

1. Isoler les indicateurs : heure, compte, appareil, relation ou endpoint concerne.
2. Suspendre temporairement le compte, la session ou l'appareil compromis si necessaire.
3. Conserver les preuves minimales dans ActivityLog.

## Containment

- Revoquer les sessions suspects et reinvalider les sessions actives.
- Revoquer le secret d'appairage d'un boitier compromis.
- Desactiver les relations tutorales suspectes et remettre toutes les permissions a false.
- Bloquer temporairement les endpoints abusifs.

## Investigation

Examiner les journaux d'acces sans extraire les mots de passe, jetons, secrets, contenus completes ou coordonnees GPS inutiles. Identifier les ressources affectees et les actions possibles.

## Remediation

Corriger la vulnerabilite, appliquer une migration si necessaire, regénerer les artefacts Serverpod, executer les tests autorises et pousser un commit distinct de la correction.

## Recuperation

Restaurer les sauvegardes uniquement apres validation. Reactiver les comptes/appareils par étapes et notifier les utilisateurs concernes.

## Post-incident

Conserver une chronologie, les impacts, les actions correctives et les risques residuels. Mettre à jour les tests de sécurité et les controles manquants.
