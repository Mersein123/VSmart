# Sauvegarde et restauration PostgreSQL

## Objectifs

- Backups chiffres au repos.
- Acces restreint aux seuls administrateurs infrastructure.
- Conservation hors base principale.
- Test de restauration reproductible.
- Redemarrage Serverpod apres restauration.

## Procedure de sauvegarde

Utiliser les outils PostgreSQL de l'environnement cible avec sauvegarde logique ou snapshot selon l'hébergeur.

Ne jamais inclure les secrets d'appairage en clair ou les jetons d'authentification dans les scripts d'archivage.
Chiffrer le fichier avant son stockage, puis supprimer les fichiers temporaires non chiffres.

## Procedure de restauration

1. Isoler l'application et interrompre les ecritures.
2. Restaurer une copie PostgreSQL dans un environnement distinct.
3. Verifier l'intégrité des tables, migrations et contraintes.
4. Exécuter:

   ```powershell
   cd vsmart_server
   dart run bin/main.dart --apply-migrations
   ```

5. Executer les tests d'intégration.
6. Valider les comptes, relations actives et derniere sauvegarde.
7. Remettre le service en ligne par phases.

## Validation periodique

Tester au moins trimestriellement une restauration depuis une sauvegarde recente. Conserver un journal daté du resultat, sans coordonnées GPS ni secrets.
