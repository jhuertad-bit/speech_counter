-- ¿Aparecen Nuevo/Registrado/Alumno en CUALQUIER campo del row?
DECLARE d0 DATE DEFAULT DATE '2025-11-25';

SELECT
  COUNT(*) AS n,
  COUNTIF(REGEXP_CONTAINS(UPPER(TO_JSON_STRING(t)), r'NUEVO')) AS rows_con_nuevo,
  COUNTIF(REGEXP_CONTAINS(UPPER(TO_JSON_STRING(t)), r'REGISTRADO')) AS rows_con_registrado,
  COUNTIF(REGEXP_CONTAINS(UPPER(TO_JSON_STRING(t)), r'\bALUMNO\b')) AS rows_con_alumno,
  COUNTIF(REGEXP_CONTAINS(UPPER(TO_JSON_STRING(t)), r'NUEVO|REGISTRADO|\bALUMNO\b')) AS rows_con_alguno
FROM `prd-utpbi-data-operation.raw_onemarketer.reporteAtenciones` AS t
WHERE fecha_evento = d0;
