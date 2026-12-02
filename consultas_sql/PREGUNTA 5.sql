USE geografia;

SELECT
    d.nombre AS departamento,
    COUNT(c.poblacion_estimada) AS ciudades_con_poblacion,
    AVG(c.poblacion_estimada) AS promedio_poblacion
FROM departamento d
INNER JOIN pais p
    ON d.id_pais = p.id_pais
INNER JOIN ciudad c
    ON d.id_departamento = c.id_departamento
WHERE p.codigo_iso2 = 'CO'
GROUP BY d.id_departamento, d.nombre
HAVING COUNT(c.poblacion_estimada) >= 2
   AND AVG(c.poblacion_estimada) > 300000
ORDER BY promedio_poblacion DESC;