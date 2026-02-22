# Weather Data Warehouse & ETL with Apache NiFi

Ce projet met en œuvre un système complet d'analyse de données météorologiques, de la collecte (ETL) à la visualisation, en passant par la modélisation dimensionnelle.

## 🚀 Objectifs
- Concevoir un **modèle dimensionnel** (Schéma en étoile) pour les données météo.
- Implémenter l'entrepôt de données sous **PostgreSQL**.
- Orchestrer les flux de données avec **Apache NiFi**.
- Réaliser des analyses et visualisations (Power BI).

## 📊 Architecture Data Warehouse
Le modèle s'appuie sur une table de faits centrale et 4 dimensions :
- `dim_localisation` : Géographie (Ville, Région, Pays).
- `dim_station` : Informations sur les stations météo.
- `dim_temps` : Temporalité détaillée (Jour, Mois, Saison, etc.).
- `dim_type_mesure` : Types de données collectées (Température, Humidité, etc.).
- `fait_observations` : Données brutes et mesures associées.

## 🛠️ Contenu du Dépôt
- `creation_tables.sql` : Scripts DDL pour l'infrastructure SQL.
- `creation_vues.sql` : Vues SQL pour l'analyse des tendances (température, précipitations).
- `NiFi_Flow.json` : Flow Apache NiFi pour le pipeline ETL.
- `data/` : Fichiers CSV d'exemple pour l'intégration.
- `Tableau de bord Power BI.pdf` : Aperçu des analyses réalisées.

## 🔧 Installation Rapide
1. Exécutez `creation_tables.sql` dans une base PostgreSQL.
2. Importez `NiFi_Flow.json` dans votre instance Apache NiFi.
3. Configurez les contrôleurs NiFi pour pointer vers votre base PostgreSQL.
4. Lancez le flow pour ingérer les données.
