USE geografia;

UPDATE ciudad c
INNER JOIN departamento d
    ON c.id_departamento = d.id_departamento
SET c.anio_referencia = 2027
WHERE d.codigo_iso3166_2 = 'CO-VAC'
  AND c.poblacion_estimada IS NOT NULL
  AND c.superficie_km2 IS NOT NULL;


SELECT
    c.nombre AS ciudad,
    c.poblacion_estimada,
    c.superficie_km2,
    c.anio_referencia
FROM ciudad c
INNER JOIN departamento d
    ON c.id_departamento = d.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-VAC';