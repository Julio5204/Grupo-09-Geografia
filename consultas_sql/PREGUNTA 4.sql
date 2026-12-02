USE geografia;

SELECT
    d.nombre AS departamento,
    COUNT(c.id_ciudad) AS cantidad_ciudades
FROM departamento d
INNER JOIN pais p
    ON d.id_pais = p.id_pais
LEFT JOIN ciudad c
    ON d.id_departamento = c.id_departamento
WHERE p.codigo_iso2 = 'CO'
GROUP BY d.id_departamento, d.nombre
HAVING COUNT(c.id_ciudad) > 2
ORDER BY cantidad_ciudades DESC;