SELECT
    dl.region,
    dt.annee,
    AVG(fo.valeur_mesure) AS temperature_moyenne
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_station ds ON fo.id_station = ds.id_station
    JOIN meteo_dw.dim_localisation dl ON fo.id_localisation = dl.id_localisation
    JOIN meteo_dw.dim_temps dt ON fo.id_temps = dt.id_temps
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
WHERE
    dtm.code_mesure = 'TEMP_MOY'
    AND dt.annee >= EXTRACT(YEAR FROM CURRENT_DATE) - 5
GROUP BY
    dl.region, dt.annee
ORDER BY
    dl.region, dt.annee;





SELECT
    dl.type_zone,
    dt.annee,
    dt.saison,
    SUM(fo.valeur_mesure) AS total_precipitation
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_station ds ON fo.id_station = ds.id_station
    JOIN meteo_dw.dim_localisation dl ON fo.id_localisation = dl.id_localisation
    JOIN meteo_dw.dim_temps dt ON fo.id_temps = dt.id_temps
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
WHERE
    dtm.code_mesure = 'PRECIP'
GROUP BY
    dl.type_zone, dt.annee, dt.saison
ORDER BY
    dl.type_zone, dt.annee, dt.saison;






SELECT
    dl.region,
    MAX(CASE WHEN dtm.code_mesure = 'TEMP_MAX' THEN fo.valeur_mesure END) -
    MIN(CASE WHEN dtm.code_mesure = 'TEMP_MIN' THEN fo.valeur_mesure END) AS ecart_temperature
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_localisation dl ON fo.id_localisation = dl.id_localisation
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
GROUP BY
    dl.region
ORDER BY
    ecart_temperature DESC;



SELECT
    ds.altitude,
    AVG(fo.valeur_mesure) AS temperature_moyenne
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_station ds ON fo.id_station = ds.id_station
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
WHERE
    dtm.code_mesure = 'TEMP_MOY'
GROUP BY
    ds.altitude
ORDER BY
    ds.altitude;




CREATE OR REPLACE VIEW meteo_dw.vue_tendance_temperature_region AS
SELECT
    dl.region,
    dt.annee,
    AVG(fo.valeur_mesure) AS temperature_moyenne
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_station ds ON fo.id_station = ds.id_station
    JOIN meteo_dw.dim_localisation dl ON fo.id_localisation = dl.id_localisation
    JOIN meteo_dw.dim_temps dt ON fo.id_temps = dt.id_temps
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
WHERE
    dtm.code_mesure = 'TEMP_MOY'
    AND dt.annee >= EXTRACT(YEAR FROM CURRENT_DATE) - 5
GROUP BY
    dl.region, dt.annee
ORDER BY
    dl.region, dt.annee;




CREATE OR REPLACE VIEW meteo_dw.vue_precipitations_zone_saison AS
SELECT
    dl.type_zone,
    dt.annee,
    dt.saison,
    SUM(fo.valeur_mesure) AS total_precipitation
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_station ds ON fo.id_station = ds.id_station
    JOIN meteo_dw.dim_localisation dl ON fo.id_localisation = dl.id_localisation
    JOIN meteo_dw.dim_temps dt ON fo.id_temps = dt.id_temps
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
WHERE
    dtm.code_mesure = 'PRECIP'
GROUP BY
    dl.type_zone, dt.annee, dt.saison
ORDER BY
    dl.type_zone, dt.annee, dt.saison;







CREATE OR REPLACE VIEW meteo_dw.vue_ecart_temperature_region AS
SELECT
    dl.region,
    MAX(CASE WHEN dtm.code_mesure = 'TEMP_MAX' THEN fo.valeur_mesure END) -
    MIN(CASE WHEN dtm.code_mesure = 'TEMP_MIN' THEN fo.valeur_mesure END) AS ecart_temperature
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_localisation dl ON fo.id_localisation = dl.id_localisation
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
GROUP BY
    dl.region
ORDER BY
    ecart_temperature DESC;





CREATE OR REPLACE VIEW meteo_dw.vue_altitude_temperature_moyenne AS
SELECT
    ds.altitude,
    AVG(fo.valeur_mesure) AS temperature_moyenne
FROM
    meteo_dw.fait_observations fo
    JOIN meteo_dw.dim_station ds ON fo.id_station = ds.id_station
    JOIN meteo_dw.dim_type_mesure dtm ON fo.id_type_mesure = dtm.id_type_mesure
WHERE
    dtm.code_mesure = 'TEMP_MOY'
GROUP BY
    ds.altitude
ORDER BY
    ds.altitude;

