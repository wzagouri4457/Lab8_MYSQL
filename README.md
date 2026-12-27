# Lab 8 : Sauvegarde, restauration et optimisation MySQL
## Objectifs
- Effectuer des sauvegardes de bases de données MySQL avec `mysqldump`.
- Restaurer des données à partir d’une sauvegarde.
- Automatiser les sauvegardes.
- Analyser les requêtes avec `EXPLAIN` et le Slow Query Log.
- Créer des index pour améliorer les performances.

## Fichiers
- `setup_test_db.sql` : script de création de la base `shop_db` et des données de test.
- `backup_shop_db_optimized.sql` : sauvegarde complète avec les options avancées.
- `backup_mysql.bat` : script de sauvegarde automatique.
## Captures d’exécution
Les captures d’exécution vont de `Capture d’écran(lab8-1) 2026-12-27 085309.png` à `Capture d’écran(lab8-8) 2026-12-27 123844.png`.

## Adaptations Linux vers Windows
Certaines commandes prévues pour Linux ont été remplacées :
- `ls -lh` par `dir`.
- `gzip` et `gunzip` par `Compress-Archive` et `Expand-Archive`.
- `backup_mysql.sh` par `backup_mysql.bat`.
- `cron` par le Planificateur de tâches (`schtasks`).

## Conclusion
Ce lab m’a permis de sauvegarder et de restaurer une base de données MySQL, d’automatiser les sauvegardes et d’optimiser les requêtes avec `EXPLAIN` et les index.
