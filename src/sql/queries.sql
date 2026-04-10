-- Nivel 1 – Exploración básica;

SELECT * FROM regions;
SELECT * FROM species;
SELECT * FROM climate;
SELECT * FROM observations;

-- 1. Primeras 10 observaciones registradas;
SELECT * FROM observations LIMIT 10;

-- 2. Identificadores de region distintos;
SELECT DISTINCT region_id FROM observations;

-- 3. Cuantas especies distintas se han observado;
SELECT COUNT(DISTINCT species_id) FROM observations;

-- 4. Cuantas observaciones hay para la region con region_id = 2;
SELECT COUNT(*) FROM observations WHERE region_id = 2;

-- 5. Cuantas observaciones se registraron el dia 1998-08-08;
SELECT COUNT(*) FROM observations WHERE observation_date = '1998-08-08';

-- Nivel 2 – Agregacion y ordenamiento;

-- 6. Cual es el region_id con mas observaciones;
SELECT region_id, COUNT(*) AS total FROM observations GROUP BY region_id ORDER BY total DESC LIMIT 1;

-- 7. Los 5 species_id mas frecuentes;
SELECT species_id, COUNT(*) AS total FROM observations GROUP BY species_id ORDER BY total DESC LIMIT 5;

-- 8. Especies con menos de 5 registros;
SELECT species_id, COUNT(*) AS total FROM observations GROUP BY species_id HAVING total < 5;

-- 9. Observadores con mas observaciones;
SELECT observer, COUNT(*) AS total FROM observations GROUP BY observer ORDER BY total DESC;

-- Nivel 3 – Relaciones entre tablas (JOIN);

-- 10. Nombre de la region para cada observacion;
SELECT o.*, r.name AS region_name FROM observations o JOIN regions r ON o.region_id = r.id;

-- 11. Nombre cientifico de cada especie registrada;
SELECT o.*, s.scientific_name FROM observations o JOIN species s ON o.species_id = s.id;

-- 12. Especie mas observada por cada region;
SELECT r.name AS region_name, s.common_name, COUNT(*) AS total FROM observations o JOIN regions r ON o.region_id = r.id JOIN species s ON o.species_id = s.id GROUP BY r.name, s.common_name ORDER BY r.name, total DESC;

-- Nivel 4 (opcional) – Manipulacion de datos;

-- 13. Insertar una nueva observacion ficticia;
INSERT INTO observations (species_id, region_id, observer, observation_date, latitude, longitude, count) VALUES (1, 1, 'obsr_test', '2026-04-10', -16.92, 145.77, 3);

-- 14. Corregir el nombre cientifico de una especie con error tipografico;
UPDATE species SET scientific_name = 'Cacatua galerita' WHERE scientific_name = 'Cacatua galerita';

-- 15. Eliminar la observacion de prueba;
DELETE FROM observations WHERE id = (SELECT MAX(id) FROM observations);
