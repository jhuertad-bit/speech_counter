-- ¿Dónde están Nuevo/Registrado/Alumno el 2025-11-25?
-- Si aparecen en otra columna, el cuadro "Nuestra API" pudo etiquetar mal.
-- Si no aparecen en ninguna → la API no los mandó (o se perdieron antes del load).

DECLARE d0 DATE DEFAULT DATE '2025-11-25';

SELECT
  COUNT(*) AS n,
  COUNTIF(NULLIF(TRIM(CAST(lcra_tipo_cli AS STRING)), '') IS NOT NULL) AS lcra_tipo_cli_lleno,
  COUNTIF(NULLIF(TRIM(CAST(lcra_lead AS STRING)), '') IS NOT NULL) AS lcra_lead_lleno,
  COUNTIF(REGEXP_CONTAINS(UPPER(IFNULL(CAST(lcra_tipo_cli AS STRING), '')), r'NUEVO|REGISTRADO|ALUMNO')) AS tipo_cli_match,
  COUNTIF(REGEXP_CONTAINS(UPPER(IFNULL(CAST(category_description AS STRING), '')), r'NUEVO|REGISTRADO|ALUMNO')) AS category_match,
  COUNTIF(REGEXP_CONTAINS(UPPER(IFNULL(CAST(lcra_origen AS STRING), '')), r'NUEVO|REGISTRADO|ALUMNO')) AS origen_match,
  COUNTIF(REGEXP_CONTAINS(UPPER(IFNULL(CAST(lcra_flujo AS STRING), '')), r'NUEVO|REGISTRADO|ALUMNO')) AS flujo_match,
  COUNTIF(REGEXP_CONTAINS(UPPER(IFNULL(CAST(lcra_postulante AS STRING), '')), r'NUEVO|REGISTRADO|ALUMNO')) AS postulante_match,
  COUNTIF(REGEXP_CONTAINS(UPPER(IFNULL(CAST(skill AS STRING), '')), r'NUEVO|REGISTRADO|ALUMNO')) AS skill_match,
  COUNTIF(REGEXP_CONTAINS(UPPER(IFNULL(CAST(event_open AS STRING), '')), r'NUEVO|REGISTRADO|ALUMNO')) AS event_open_match
FROM `prd-utpbi-data-operation.raw_onemarketer.reporteAtenciones`
WHERE fecha_evento = d0;

-- Distribución lead (debe ~380)
SELECT lcra_lead, COUNT(*) AS n
FROM `prd-utpbi-data-operation.raw_onemarketer.reporteAtenciones`
WHERE fecha_evento = d0
  AND NULLIF(TRIM(CAST(lcra_lead AS STRING)), '') IS NOT NULL
GROUP BY 1
ORDER BY 2 DESC;
