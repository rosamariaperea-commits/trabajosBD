--=======================================================================================
-- PASO COMUN C1.agregar población estimada a las ciudades 
-- Se agrega un campo para registrar la población de habitantes 
-- Permite valores nulos y números enteros mayores o iguales a cero
-- y permitir que el dato quede sin valor cuando se desconozca

ALTER TABLE ciudad ADD COMUN poblacion_estimada INT UNSIGNED NULL;

--=======================================================================================
-- PREGUNTA 1.  Presente las ciudades cuyo nombre contiene 
-- la secuencia «a» y cuyo código DIVIPOLA comienza por 76

SELECT * FROM ciudad WHERE nombre LIKE '%a%' AND codigo_divipola LIKE '76%';

--=======================================================================================
--Pregunta 2. Identifique las divisiones administrativas 
--que tienen el mismo nombre en países diferentes. Muestre cada pareja una sola vez

SELECT a.nombre AS division, p1.nombre AS pais_1, p2.nombre AS pais_2 
FROM departamento a JOIN departamento b ON a.nombre = b.nombre AND a.id_pais < b.id_pais 
JOIN pais p1 ON a.id_pais = p1.id_pais JOIN pais p2 ON b.id_pais = p2.id_pais;

--=======================================================================================
--Pregunta 3. Construya un directorio de países, divisiones administrativas y
-- ciudades que conserve todos los países, aun cuando falten los niveles inferiores

SELECT p.nombre AS pais, d.nombre AS division_administrativa, c.nombre AS ciudad 
FROM pais p 
LEFT JOIN departamento d ON p.id_pais = d.id_pais 
LEFT JOIN ciudad c ON d.id_departamento = c.id_departamento;

--=======================================================================================
--Pregunta 4. Determine cuántos países y territorios están registrados en cada continente

SELECT c.nombre AS continente, COUNT(p.id_pais) AS total_paises
FROM continente c LEFT JOIN pais p ON c.id_continente = p.id_continente GROUP BY c.id_continente, c.nombre;

--===========================================================================================
--Paso C2. Agregue a la tabla de ciudades el atributo de superficie en kilómetros cuadrados,
-- con dos decimales. Si la superficie se conoce, debe ser mayor que cero. Si se desconoce, 
--deje el dato sin valor

ALTER TABLE ciudad ADD COLUMN superficie_km2 DECIMAL(10,2) NULL DEFAULT NULL,
 ADD CONSTRAINT chk_superficie_positiva CHECK (superficie_km2 > 0);

--actulizamos los datos 

UPDATE ciudad SET superficie_km2 = 380.00 WHERE codigo_divipola = '05001';
UPDATE ciudad SET superficie_km2 = 150.00 WHERE codigo_divipola = '05088';
UPDATE ciudad SET superficie_km2 = 560.00 WHERE codigo_divipola = '76001';
UPDATE ciudad SET superficie_km2 = 6078.00 WHERE codigo_divipola = '76109';
UPDATE ciudad SET superficie_km2 = 1160.00 WHERE codigo_divipola = '76520';
UPDATE ciudad SET superficie_km2 = 910.00 WHERE codigo_divipola = '76834';
UPDATE ciudad SET superficie_km2 = 3300.00 WHERE codigo_divipola = '27001';
UPDATE ciudad SET superficie_km2 = 512.00 WHERE codigo_divipola = '19001';
UPDATE ciudad SET superficie_km2 = 1100.00 WHERE codigo_divipola = '52001';
UPDATE ciudad SET superficie_km2 = 1700.00 WHERE codigo_divipola = '52356';
 p.id_continente GROUP BY c.id_continente, c.nombre;

--===========================================================================================
--Paso C3. Agregue a la tabla de ciudades un atributo para indicar si 
--un registro está activo o inactivo. Los registros existentes deben quedar activos y
--los nuevos deben quedar activos por defecto.

ALTER TABLE ciudad ADD COLUMN activo BOOLEAN NOT NULL DEFAULT TRUE;

--comprobar los datos ingresados 
--Verificar que los registros existentes quedaron activos
SELECT nombre, activo FROM ciudad LIMIT 5;

--Verificar la configuración por defecto para registros nuevos
DESCRIBE ciudad;

-- Prueba real con un registro nuevo
INSERT INTO ciudad (nombre, id_departamento) VALUES ('Ciudad Prueba', 1);
SELECT nombre, activo FROM ciudad WHERE nombre = 'Ciudad Prueba';

--===========================================================================================
--Paso C4. Agregue a la tabla de ciudades el atributo de año de referencia
-- de las estimaciones. Permita que quede sin valor cuando el año se desconozca.

ALTER TABLE ciudad ADD COLUMN anio_referencia YEAR NULL DEFAULT NULL;
-- compruebo 
DESCRIBE Ciudad;

--====================================================================================================
--Paso C5. Cambie la longitud máxima del atributo de nombre en la tabla de ciudades a 200 caracteres.
--Conserve las restricciones que ya tiene ese atributo.

ALTER TABLE ciudad MODIFY COLUMN nombre VARCHAR(200) NOT NULL;
-- compruebo 
DESCRIBE Ciudad;

--==============================================================================================================
--Paso C6. Agregue a la tabla de departamentos un atributo temporal de observaciones de 
--hasta 250 caracteres. Compruebe que el atributo quedó creado y después elimínelo sin perder los demás datos

--crear
ALTER TABLE departamento ADD COLUMN observaciones VARCHAR(250) NULL;
-- compruebo 
DESCRIBE Ciudad;
-- borrar
ALTER TABLE departamento DROP COLUMN observaciones;
-- compruebo 
DESCRIBE Ciudad;

--==============================================================================================================
--Paso C7. Actualice los registros de las diez ciudades con la población y la superficie
-- indicadas en la tabla de datos de práctica. Use 2026 como año de referencia. No modifique las demás ciudades

UPDATE ciudad SET poblacion_estimada = 2500000, superficie_km2 = 380.00, anio_referencia = 2026 WHERE codigo_divipola = '05001';
UPDATE ciudad SET poblacion_estimada = 550000, superficie_km2 = 150.00, anio_referencia = 2026 WHERE codigo_divipola = '05088';
UPDATE ciudad SET poblacion_estimada = 2200000, superficie_km2 = 560.00, anio_referencia = 2026 WHERE codigo_divipola = '76001';
UPDATE ciudad SET poblacion_estimada = 310000, superficie_km2 = 6078.00, anio_referencia = 2026 WHERE codigo_divipola = '76109';
UPDATE ciudad SET poblacion_estimada = 350000, superficie_km2 = 1160.00, anio_referencia = 2026 WHERE codigo_divipola = '76520';
UPDATE ciudad SET poblacion_estimada = 210000, superficie_km2 = 910.00, anio_referencia = 2026 WHERE codigo_divipola = '76834';
UPDATE ciudad SET poblacion_estimada = 130000, superficie_km2 = 3300.00, anio_referencia = 2026 WHERE codigo_divipola = '27001';
UPDATE ciudad SET poblacion_estimada = 320000, superficie_km2 = 512.00, anio_referencia = 2026 WHERE codigo_divipola = '19001';
UPDATE ciudad SET poblacion_estimada = 400000, superficie_km2 = 1100.00, anio_referencia = 2026 WHERE codigo_divipola = '52001';
UPDATE ciudad SET poblacion_estimada = 115000, superficie_km2 = 1700.00, anio_referencia = 2026 WHERE codigo_divipola = '52356';

-- compruebo 
SELECT codigo_divipola, nombre, poblacion_estimada, superficie_km2, anio_referencia 
FROM ciudad WHERE anio_referencia = 2026;

--==============================================================================================================
--Paso C8. Agregue a la tabla de divisiones administrativas un registro ficticio llamado «Zona de Pruebas» 
--en Colombia, con código internacional CO-ZPR, sin código local y tipo «Zona experimental»

INSERT INTO departamento (id_pais, nombre, codigo_iso3166_2, codigo_local, tipo)
VALUES ((SELECT id_pais FROM pais WHERE nombre = 'Colombia'), 'Zona de Pruebas', 'CO-ZPR', NULL, 'Zona experimental');
-- compruebo 
SELECT * FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR';

--==============================================================================================================
--Paso C9. Agregue a la tabla de ciudades dos registros ficticios asociados con la Zona de Pruebas. 
--Para Puerto Laboratorio, registre 12000 habitantes y 40 km². Para Villa Ensayo, registre 8000 habitantes y 25 km².
-- Ambos registros deben quedar sin código DIVIPOLA y con año de referencia 2026.


INSERT INTO ciudad (id_departamento, codigo_divipola, nombre, poblacion_estimada, superficie_km2, anio_referencia)
VALUES 
  ((SELECT id_departamento FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR'), NULL, 'Puerto Laboratorio', 12000, 40.00, 2026),
  ((SELECT id_departamento FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR'), NULL, 'Villa Ensayo', 8000, 25.00, 2026);

-- compruebo

SELECT * FROM ciudad WHERE nombre IN ('Puerto Laboratorio', 'Villa Ensayo');

--===============================================================================================================
--Pregunta 5. Identifique el nombre de la ciudad o ciudades con la menor superficie conocida, incluyendo empates

SELECT nombre, superficie_km2
FROM ciudadWHERE superficie_km2 = (SELECT MIN(superficie_km2) FROM ciudad);

--===============================================================================================================
--Pregunta 6. Identifique los departamentos con cobertura de población inferior al 50 %, excluyendo 
--los que no tienen ciudades registradas

SELECT 
    d.nombre AS departamento,
    COUNT(c.id_ciudad) AS total_ciudades,
    COUNT(c.poblacion_estimada) AS ciudades_con_poblacion,
    ROUND((COUNT(c.poblacion_estimada) * 100.0) / COUNT(c.id_ciudad), 2) AS cobertura_porcentaje
FROM departamento d
INNER JOIN ciudad c ON d.id_departamento = c.id_departamento
GROUP BY d.id_departamento, d.nombre
HAVING (COUNT(c.poblacion_estimada) * 100.0) / COUNT(c.id_ciudad) < 50
ORDER BY cobertura_porcentaje ASC, d.nombre ASC;

--=======================================================================================================================
-- Pregunta 7. Retire las ciudades que todavía pertenecen a la Zona de Pruebas, sin afectar ciudades de otras divisiones

DELETE FROM ciudad
WHERE id_departamento = (
    SELECT id_departamento 
    FROM departamento 
    WHERE codigo_iso3166_2 = 'CO-ZPR'
);

-- Confirmar que ya no hay ciudades en la Zona de Pruebas (debe devolver 0)
SELECT COUNT(*) AS ciudades_restantes
FROM ciudad c
JOIN departamento d ON c.id_departamento = d.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-ZPR';

-- Confirmar que la Zona de Pruebas sigue existiendo en departamento
SELECT * FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR';

--=======================================================================================================================
--Pregunta 8. Retire la Zona de Pruebas una vez que no tenga ciudades asociadas. Compruebe que 
--Colombia y sus demás divisiones permanezcan intactas

DELETE FROM departamento
WHERE codigo_iso3166_2 = 'CO-ZPR';

-- Confirmar que la Zona de Pruebas ya no existe (debe devolver 0)
SELECT COUNT(*) AS existe_zona_pruebas
FROM departamento
WHERE codigo_iso3166_2 = 'CO-ZPR';

-- Verificar que Colombia sigue activa y conserva sus 33 divisiones oficiales (32 departamentos + Bogotá D.C.)
SELECT p.nombre AS pais, COUNT(d.id_departamento) AS total_divisiones
FROM pais p
LEFT JOIN departamento d ON p.id_pais = d.id_pais
WHERE p.nombre = 'Colombia'
GROUP BY p.id_pais, p.nombre;