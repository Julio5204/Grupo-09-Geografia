USE geografia;

SELECT DISTINCT p.nombre AS pais
FROM pais p
INNER JOIN departamento d
    ON p.id_pais = d.id_pais
INNER JOIN ciudad c
    ON d.id_departamento = c.id_departamento
ORDER BY p.nombre;