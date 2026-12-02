USE geografia;

SELECT
    d.nombre AS departamento,
    c.nombre AS ciudad
FROM departamento d
LEFT JOIN ciudad c
    ON d.id_departamento = c.id_departamento
ORDER BY d.nombre, c.nombre;


SELECT
    d.nombre AS departamento,
    c.nombre AS ciudad
FROM ciudad c
RIGHT JOIN departamento d
    ON c.id_departamento = d.id_departamento
ORDER BY d.nombre, c.nombre;