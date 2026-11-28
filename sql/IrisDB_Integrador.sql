-- IrisDB | MySQL 8.0.30+ | Fuente: UCI Iris (150 registros)
-- Ejecutar desde Workbench con una cuenta administradora.
-- Reconstruye los objetos y datos del proyecto; ejecutar una vez en un esquema de trabajo.

CREATE DATABASE IF NOT EXISTS irisdb;
USE irisdb;
SELECT CURRENT_USER() AS usuario_conectado, DATABASE() AS base_activa;

-- Reinicio de objetos.
DROP TRIGGER IF EXISTS trg_medicion_insert;
DROP TRIGGER IF EXISTS trg_medicion_update;
DROP TRIGGER IF EXISTS trg_medicion_delete;
DROP TABLE IF EXISTS bitacora_mediciones;
DROP TABLE IF EXISTS dato_cifrado_demo;
DROP TABLE IF EXISTS usuarios_demo;
DROP TABLE IF EXISTS mediciones;
DROP TABLE IF EXISTS staging_iris;
DROP TABLE IF EXISTS especies;

-- 1. Estructura (DDL)
CREATE TABLE especies (
    id_especie INT AUTO_INCREMENT PRIMARY KEY,
    nombre_especie VARCHAR(30) NOT NULL UNIQUE
);

-- Entrada temporal para revisar y limpiar los datos.
CREATE TABLE staging_iris (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    largo_sepalo VARCHAR(20),
    ancho_sepalo VARCHAR(20),
    largo_petalo VARCHAR(20),
    ancho_petalo VARCHAR(20),
    especie VARCHAR(40),
    origen VARCHAR(10) NOT NULL
);

CREATE TABLE mediciones (
    id_medicion INT AUTO_INCREMENT PRIMARY KEY,
    id_especie INT NOT NULL,
    largo_sepalo DECIMAL(3,1) NOT NULL,
    ancho_sepalo DECIMAL(3,1) NOT NULL,
    largo_petalo DECIMAL(3,1) NOT NULL,
    ancho_petalo DECIMAL(3,1) NOT NULL,
    CONSTRAINT fk_mediciones_especies
        FOREIGN KEY (id_especie) REFERENCES especies(id_especie),
    CONSTRAINT ck_largo_sepalo CHECK (largo_sepalo BETWEEN 4.0 AND 8.0),
    CONSTRAINT ck_ancho_sepalo CHECK (ancho_sepalo BETWEEN 2.0 AND 4.5),
    CONSTRAINT ck_largo_petalo CHECK (largo_petalo BETWEEN 1.0 AND 7.0),
    CONSTRAINT ck_ancho_petalo CHECK (ancho_petalo BETWEEN 0.1 AND 2.6)
);

-- Ejemplo de almacenamiento de hashes.
CREATE TABLE usuarios_demo (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    sal CHAR(32) NOT NULL,
    clave_hash CHAR(64) NOT NULL
);

-- Se guarda el IV y la sal; la clave no se almacena.
CREATE TABLE dato_cifrado_demo (
    id_dato INT AUTO_INCREMENT PRIMARY KEY,
    contenido_cifrado VARBINARY(255) NOT NULL,
    vector_inicializacion BINARY(16) NOT NULL,
    sal_cifrado BINARY(16) NOT NULL
);

-- La bitacora conserva los cambios aunque se elimine una medicion.
CREATE TABLE bitacora_mediciones (
    id_bitacora INT AUTO_INCREMENT PRIMARY KEY,
    fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_db VARCHAR(100) NOT NULL,
    accion VARCHAR(10) NOT NULL,
    id_medicion INT NOT NULL,
    detalle VARCHAR(255)
);

INSERT INTO especies (nombre_especie) VALUES
('Iris-setosa'),
('Iris-versicolor'),
('Iris-virginica');

-- 2. Extraccion: 150 registros de UCI Iris.
INSERT INTO staging_iris
(largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo, especie, origen)
VALUES
    ('5.1','3.5','1.4','0.2','Iris-setosa','FUENTE'),
    ('4.9','3.0','1.4','0.2','Iris-setosa','FUENTE'),
    ('4.7','3.2','1.3','0.2','Iris-setosa','FUENTE'),
    ('4.6','3.1','1.5','0.2','Iris-setosa','FUENTE'),
    ('5.0','3.6','1.4','0.2','Iris-setosa','FUENTE'),
    ('5.4','3.9','1.7','0.4','Iris-setosa','FUENTE'),
    ('4.6','3.4','1.4','0.3','Iris-setosa','FUENTE'),
    ('5.0','3.4','1.5','0.2','Iris-setosa','FUENTE'),
    ('4.4','2.9','1.4','0.2','Iris-setosa','FUENTE'),
    ('4.9','3.1','1.5','0.1','Iris-setosa','FUENTE'),
    ('5.4','3.7','1.5','0.2','Iris-setosa','FUENTE'),
    ('4.8','3.4','1.6','0.2','Iris-setosa','FUENTE'),
    ('4.8','3.0','1.4','0.1','Iris-setosa','FUENTE'),
    ('4.3','3.0','1.1','0.1','Iris-setosa','FUENTE'),
    ('5.8','4.0','1.2','0.2','Iris-setosa','FUENTE'),
    ('5.7','4.4','1.5','0.4','Iris-setosa','FUENTE'),
    ('5.4','3.9','1.3','0.4','Iris-setosa','FUENTE'),
    ('5.1','3.5','1.4','0.3','Iris-setosa','FUENTE'),
    ('5.7','3.8','1.7','0.3','Iris-setosa','FUENTE'),
    ('5.1','3.8','1.5','0.3','Iris-setosa','FUENTE'),
    ('5.4','3.4','1.7','0.2','Iris-setosa','FUENTE'),
    ('5.1','3.7','1.5','0.4','Iris-setosa','FUENTE'),
    ('4.6','3.6','1.0','0.2','Iris-setosa','FUENTE'),
    ('5.1','3.3','1.7','0.5','Iris-setosa','FUENTE'),
    ('4.8','3.4','1.9','0.2','Iris-setosa','FUENTE'),
    ('5.0','3.0','1.6','0.2','Iris-setosa','FUENTE'),
    ('5.0','3.4','1.6','0.4','Iris-setosa','FUENTE'),
    ('5.2','3.5','1.5','0.2','Iris-setosa','FUENTE'),
    ('5.2','3.4','1.4','0.2','Iris-setosa','FUENTE'),
    ('4.7','3.2','1.6','0.2','Iris-setosa','FUENTE'),
    ('4.8','3.1','1.6','0.2','Iris-setosa','FUENTE'),
    ('5.4','3.4','1.5','0.4','Iris-setosa','FUENTE'),
    ('5.2','4.1','1.5','0.1','Iris-setosa','FUENTE'),
    ('5.5','4.2','1.4','0.2','Iris-setosa','FUENTE'),
    ('4.9','3.1','1.5','0.2','Iris-setosa','FUENTE'),
    ('5.0','3.2','1.2','0.2','Iris-setosa','FUENTE'),
    ('5.5','3.5','1.3','0.2','Iris-setosa','FUENTE'),
    ('4.9','3.6','1.4','0.1','Iris-setosa','FUENTE'),
    ('4.4','3.0','1.3','0.2','Iris-setosa','FUENTE'),
    ('5.1','3.4','1.5','0.2','Iris-setosa','FUENTE'),
    ('5.0','3.5','1.3','0.3','Iris-setosa','FUENTE'),
    ('4.5','2.3','1.3','0.3','Iris-setosa','FUENTE'),
    ('4.4','3.2','1.3','0.2','Iris-setosa','FUENTE'),
    ('5.0','3.5','1.6','0.6','Iris-setosa','FUENTE'),
    ('5.1','3.8','1.9','0.4','Iris-setosa','FUENTE'),
    ('4.8','3.0','1.4','0.3','Iris-setosa','FUENTE'),
    ('5.1','3.8','1.6','0.2','Iris-setosa','FUENTE'),
    ('4.6','3.2','1.4','0.2','Iris-setosa','FUENTE'),
    ('5.3','3.7','1.5','0.2','Iris-setosa','FUENTE'),
    ('5.0','3.3','1.4','0.2','Iris-setosa','FUENTE'),
    ('7.0','3.2','4.7','1.4','Iris-versicolor','FUENTE'),
    ('6.4','3.2','4.5','1.5','Iris-versicolor','FUENTE'),
    ('6.9','3.1','4.9','1.5','Iris-versicolor','FUENTE'),
    ('5.5','2.3','4.0','1.3','Iris-versicolor','FUENTE'),
    ('6.5','2.8','4.6','1.5','Iris-versicolor','FUENTE'),
    ('5.7','2.8','4.5','1.3','Iris-versicolor','FUENTE'),
    ('6.3','3.3','4.7','1.6','Iris-versicolor','FUENTE'),
    ('4.9','2.4','3.3','1.0','Iris-versicolor','FUENTE'),
    ('6.6','2.9','4.6','1.3','Iris-versicolor','FUENTE'),
    ('5.2','2.7','3.9','1.4','Iris-versicolor','FUENTE'),
    ('5.0','2.0','3.5','1.0','Iris-versicolor','FUENTE'),
    ('5.9','3.0','4.2','1.5','Iris-versicolor','FUENTE'),
    ('6.0','2.2','4.0','1.0','Iris-versicolor','FUENTE'),
    ('6.1','2.9','4.7','1.4','Iris-versicolor','FUENTE'),
    ('5.6','2.9','3.6','1.3','Iris-versicolor','FUENTE'),
    ('6.7','3.1','4.4','1.4','Iris-versicolor','FUENTE'),
    ('5.6','3.0','4.5','1.5','Iris-versicolor','FUENTE'),
    ('5.8','2.7','4.1','1.0','Iris-versicolor','FUENTE'),
    ('6.2','2.2','4.5','1.5','Iris-versicolor','FUENTE'),
    ('5.6','2.5','3.9','1.1','Iris-versicolor','FUENTE'),
    ('5.9','3.2','4.8','1.8','Iris-versicolor','FUENTE'),
    ('6.1','2.8','4.0','1.3','Iris-versicolor','FUENTE'),
    ('6.3','2.5','4.9','1.5','Iris-versicolor','FUENTE'),
    ('6.1','2.8','4.7','1.2','Iris-versicolor','FUENTE'),
    ('6.4','2.9','4.3','1.3','Iris-versicolor','FUENTE'),
    ('6.6','3.0','4.4','1.4','Iris-versicolor','FUENTE'),
    ('6.8','2.8','4.8','1.4','Iris-versicolor','FUENTE'),
    ('6.7','3.0','5.0','1.7','Iris-versicolor','FUENTE'),
    ('6.0','2.9','4.5','1.5','Iris-versicolor','FUENTE'),
    ('5.7','2.6','3.5','1.0','Iris-versicolor','FUENTE'),
    ('5.5','2.4','3.8','1.1','Iris-versicolor','FUENTE'),
    ('5.5','2.4','3.7','1.0','Iris-versicolor','FUENTE'),
    ('5.8','2.7','3.9','1.2','Iris-versicolor','FUENTE'),
    ('6.0','2.7','5.1','1.6','Iris-versicolor','FUENTE'),
    ('5.4','3.0','4.5','1.5','Iris-versicolor','FUENTE'),
    ('6.0','3.4','4.5','1.6','Iris-versicolor','FUENTE'),
    ('6.7','3.1','4.7','1.5','Iris-versicolor','FUENTE'),
    ('6.3','2.3','4.4','1.3','Iris-versicolor','FUENTE'),
    ('5.6','3.0','4.1','1.3','Iris-versicolor','FUENTE'),
    ('5.5','2.5','4.0','1.3','Iris-versicolor','FUENTE'),
    ('5.5','2.6','4.4','1.2','Iris-versicolor','FUENTE'),
    ('6.1','3.0','4.6','1.4','Iris-versicolor','FUENTE'),
    ('5.8','2.6','4.0','1.2','Iris-versicolor','FUENTE'),
    ('5.0','2.3','3.3','1.0','Iris-versicolor','FUENTE'),
    ('5.6','2.7','4.2','1.3','Iris-versicolor','FUENTE'),
    ('5.7','3.0','4.2','1.2','Iris-versicolor','FUENTE'),
    ('5.7','2.9','4.2','1.3','Iris-versicolor','FUENTE'),
    ('6.2','2.9','4.3','1.3','Iris-versicolor','FUENTE'),
    ('5.1','2.5','3.0','1.1','Iris-versicolor','FUENTE'),
    ('5.7','2.8','4.1','1.3','Iris-versicolor','FUENTE'),
    ('6.3','3.3','6.0','2.5','Iris-virginica','FUENTE'),
    ('5.8','2.7','5.1','1.9','Iris-virginica','FUENTE'),
    ('7.1','3.0','5.9','2.1','Iris-virginica','FUENTE'),
    ('6.3','2.9','5.6','1.8','Iris-virginica','FUENTE'),
    ('6.5','3.0','5.8','2.2','Iris-virginica','FUENTE'),
    ('7.6','3.0','6.6','2.1','Iris-virginica','FUENTE'),
    ('4.9','2.5','4.5','1.7','Iris-virginica','FUENTE'),
    ('7.3','2.9','6.3','1.8','Iris-virginica','FUENTE'),
    ('6.7','2.5','5.8','1.8','Iris-virginica','FUENTE'),
    ('7.2','3.6','6.1','2.5','Iris-virginica','FUENTE'),
    ('6.5','3.2','5.1','2.0','Iris-virginica','FUENTE'),
    ('6.4','2.7','5.3','1.9','Iris-virginica','FUENTE'),
    ('6.8','3.0','5.5','2.1','Iris-virginica','FUENTE'),
    ('5.7','2.5','5.0','2.0','Iris-virginica','FUENTE'),
    ('5.8','2.8','5.1','2.4','Iris-virginica','FUENTE'),
    ('6.4','3.2','5.3','2.3','Iris-virginica','FUENTE'),
    ('6.5','3.0','5.5','1.8','Iris-virginica','FUENTE'),
    ('7.7','3.8','6.7','2.2','Iris-virginica','FUENTE'),
    ('7.7','2.6','6.9','2.3','Iris-virginica','FUENTE'),
    ('6.0','2.2','5.0','1.5','Iris-virginica','FUENTE'),
    ('6.9','3.2','5.7','2.3','Iris-virginica','FUENTE'),
    ('5.6','2.8','4.9','2.0','Iris-virginica','FUENTE'),
    ('7.7','2.8','6.7','2.0','Iris-virginica','FUENTE'),
    ('6.3','2.7','4.9','1.8','Iris-virginica','FUENTE'),
    ('6.7','3.3','5.7','2.1','Iris-virginica','FUENTE'),
    ('7.2','3.2','6.0','1.8','Iris-virginica','FUENTE'),
    ('6.2','2.8','4.8','1.8','Iris-virginica','FUENTE'),
    ('6.1','3.0','4.9','1.8','Iris-virginica','FUENTE'),
    ('6.4','2.8','5.6','2.1','Iris-virginica','FUENTE'),
    ('7.2','3.0','5.8','1.6','Iris-virginica','FUENTE'),
    ('7.4','2.8','6.1','1.9','Iris-virginica','FUENTE'),
    ('7.9','3.8','6.4','2.0','Iris-virginica','FUENTE'),
    ('6.4','2.8','5.6','2.2','Iris-virginica','FUENTE'),
    ('6.3','2.8','5.1','1.5','Iris-virginica','FUENTE'),
    ('6.1','2.6','5.6','1.4','Iris-virginica','FUENTE'),
    ('7.7','3.0','6.1','2.3','Iris-virginica','FUENTE'),
    ('6.3','3.4','5.6','2.4','Iris-virginica','FUENTE'),
    ('6.4','3.1','5.5','1.8','Iris-virginica','FUENTE'),
    ('6.0','3.0','4.8','1.8','Iris-virginica','FUENTE'),
    ('6.9','3.1','5.4','2.1','Iris-virginica','FUENTE'),
    ('6.7','3.1','5.6','2.4','Iris-virginica','FUENTE'),
    ('6.9','3.1','5.1','2.3','Iris-virginica','FUENTE'),
    ('5.8','2.7','5.1','1.9','Iris-virginica','FUENTE'),
    ('6.8','3.2','5.9','2.3','Iris-virginica','FUENTE'),
    ('6.7','3.3','5.7','2.5','Iris-virginica','FUENTE'),
    ('6.7','3.0','5.2','2.3','Iris-virginica','FUENTE'),
    ('6.3','2.5','5.0','1.9','Iris-virginica','FUENTE'),
    ('6.5','3.0','5.2','2.0','Iris-virginica','FUENTE'),
    ('6.2','3.4','5.4','2.3','Iris-virginica','FUENTE'),
    ('5.9','3.0','5.1','1.8','Iris-virginica','FUENTE');

-- Filas de prueba ETL; no pertenecen al conjunto original.
INSERT INTO staging_iris
(largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo, especie, origen)
VALUES
('5.1','3.5','1.4','0.2','Iris-setosa','PRUEBA'),
('5.0',NULL,'1.5','0.2','Iris-setosa','PRUEBA'),
('dato','3.1','1.5','0.2','Iris-setosa','PRUEBA'),
('99.9','3.1','1.5','0.2','Iris-setosa','PRUEBA'),
('5.0','3.4','1.5','0.2','Iris-desconocida','PRUEBA');

-- 3. Revision de calidad antes de la limpieza.
SELECT COUNT(*) AS registros_antes FROM staging_iris; -- 155
SELECT * FROM staging_iris ORDER BY id_registro LIMIT 15;

-- Valores nulos.
SELECT * FROM staging_iris
WHERE largo_sepalo IS NULL OR ancho_sepalo IS NULL
   OR largo_petalo IS NULL OR ancho_petalo IS NULL;

-- Valores no numericos.
SELECT * FROM staging_iris
WHERE (largo_sepalo IS NOT NULL AND largo_sepalo NOT REGEXP '^[0-9]+([.][0-9]+)?$')
   OR (ancho_sepalo IS NOT NULL AND ancho_sepalo NOT REGEXP '^[0-9]+([.][0-9]+)?$')
   OR (largo_petalo IS NOT NULL AND largo_petalo NOT REGEXP '^[0-9]+([.][0-9]+)?$')
   OR (ancho_petalo IS NOT NULL AND ancho_petalo NOT REGEXP '^[0-9]+([.][0-9]+)?$');

-- Valores fuera de rango.
SELECT * FROM staging_iris
WHERE (CASE WHEN largo_sepalo REGEXP '^[0-9]+([.][0-9]+)?$'
            THEN CAST(largo_sepalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 4.0 AND 8.0
   OR (CASE WHEN ancho_sepalo REGEXP '^[0-9]+([.][0-9]+)?$'
            THEN CAST(ancho_sepalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 2.0 AND 4.5
   OR (CASE WHEN largo_petalo REGEXP '^[0-9]+([.][0-9]+)?$'
            THEN CAST(largo_petalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 1.0 AND 7.0
   OR (CASE WHEN ancho_petalo REGEXP '^[0-9]+([.][0-9]+)?$'
            THEN CAST(ancho_petalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 0.1 AND 2.6;

-- Categorias no registradas.
SELECT * FROM staging_iris
WHERE especie NOT IN ('Iris-setosa','Iris-versicolor','Iris-virginica');

-- Las dos observaciones originales iguales se conservan.
SELECT largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo, especie,
       COUNT(*) AS repeticiones,
       GROUP_CONCAT(id_registro ORDER BY id_registro) AS ids,
       GROUP_CONCAT(origen ORDER BY id_registro) AS origenes
FROM staging_iris
GROUP BY largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo, especie
HAVING COUNT(*) > 1;

-- 4. Limpieza y carga ETL. Se eliminan cuatro filas de prueba no validas.
DELETE FROM staging_iris
WHERE origen = 'PRUEBA'
  AND (
      largo_sepalo IS NULL OR ancho_sepalo IS NULL
      OR largo_petalo IS NULL OR ancho_petalo IS NULL
      OR (CASE WHEN largo_sepalo REGEXP '^[0-9]+([.][0-9]+)?$'
               THEN CAST(largo_sepalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 4.0 AND 8.0
      OR (CASE WHEN ancho_sepalo REGEXP '^[0-9]+([.][0-9]+)?$'
               THEN CAST(ancho_sepalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 2.0 AND 4.5
      OR (CASE WHEN largo_petalo REGEXP '^[0-9]+([.][0-9]+)?$'
               THEN CAST(largo_petalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 1.0 AND 7.0
      OR (CASE WHEN ancho_petalo REGEXP '^[0-9]+([.][0-9]+)?$'
               THEN CAST(ancho_petalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 0.1 AND 2.6
      OR especie NOT IN ('Iris-setosa','Iris-versicolor','Iris-virginica')
  );

SELECT COUNT(*) AS registros_tras_validar FROM staging_iris; -- 151

-- Se elimina la repeticion de prueba, no las observaciones originales iguales.
DELETE FROM staging_iris
WHERE origen = 'PRUEBA'
  AND largo_sepalo = '5.1' AND ancho_sepalo = '3.5'
  AND largo_petalo = '1.4' AND ancho_petalo = '0.2'
  AND especie = 'Iris-setosa';

SELECT COUNT(*) AS registros_limpios FROM staging_iris; -- 150

-- Carga de las 150 observaciones originales.
INSERT INTO mediciones
(id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo)
SELECT e.id_especie,
       CAST(s.largo_sepalo AS DECIMAL(3,1)),
       CAST(s.ancho_sepalo AS DECIMAL(3,1)),
       CAST(s.largo_petalo AS DECIMAL(3,1)),
       CAST(s.ancho_petalo AS DECIMAL(3,1))
FROM staging_iris AS s
INNER JOIN especies AS e ON s.especie = e.nombre_especie
WHERE s.origen = 'FUENTE'
ORDER BY s.id_registro;

-- Resultado de la carga.
SELECT COUNT(*) AS total_mediciones FROM mediciones; -- 150
SELECT e.nombre_especie, COUNT(*) AS total
FROM mediciones AS m
INNER JOIN especies AS e ON m.id_especie = e.id_especie
GROUP BY e.nombre_especie
ORDER BY e.id_especie; -- 50 por especie

-- 5. Consultas de uso.
SELECT * FROM especies;
SELECT * FROM mediciones ORDER BY id_medicion LIMIT 20;

-- Consulta relacionada.
SELECT m.id_medicion, e.nombre_especie, m.largo_sepalo, m.ancho_sepalo,
       m.largo_petalo, m.ancho_petalo
FROM mediciones AS m
INNER JOIN especies AS e ON m.id_especie = e.id_especie
ORDER BY e.nombre_especie, m.id_medicion;

-- Promedio por especie.
SELECT e.nombre_especie, AVG(m.largo_petalo) AS promedio_largo_petalo
FROM mediciones AS m
INNER JOIN especies AS e ON m.id_especie = e.id_especie
GROUP BY e.nombre_especie
ORDER BY promedio_largo_petalo DESC;

-- Filtro y ordenamiento.
SELECT * FROM mediciones
WHERE largo_petalo > 5.0
ORDER BY largo_petalo DESC;

-- Agrupacion con HAVING.
SELECT e.nombre_especie, AVG(m.largo_petalo) AS promedio
FROM mediciones AS m
INNER JOIN especies AS e ON m.id_especie = e.id_especie
GROUP BY e.nombre_especie
HAVING AVG(m.largo_petalo) > 3.0;

-- Subconsulta.
SELECT * FROM mediciones
WHERE largo_petalo > (SELECT AVG(largo_petalo) FROM mediciones)
ORDER BY largo_petalo DESC;

-- 6. Prueba CRUD; ROLLBACK conserva los 150 registros.
START TRANSACTION;
INSERT INTO mediciones
(id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo)
VALUES (1, 5.0, 3.4, 1.5, 0.2);
SET @id_prueba = LAST_INSERT_ID();
SELECT * FROM mediciones WHERE id_medicion = @id_prueba;

UPDATE mediciones
SET ancho_sepalo = 3.6
WHERE id_medicion = @id_prueba;
SELECT * FROM mediciones WHERE id_medicion = @id_prueba;

DELETE FROM mediciones WHERE id_medicion = @id_prueba;
SELECT * FROM mediciones WHERE id_medicion = @id_prueba;
ROLLBACK;

SELECT COUNT(*) AS total_despues_crud FROM mediciones; -- 150

-- 7. Cifrado de prueba AES-256-CBC.
SET block_encryption_mode = 'aes-256-cbc';
SET @clave_demo = HEX(RANDOM_BYTES(32));
SET @iv_demo = RANDOM_BYTES(16);
SET @sal_aes = RANDOM_BYTES(16);

INSERT INTO dato_cifrado_demo
(contenido_cifrado, vector_inicializacion, sal_cifrado)
VALUES (AES_ENCRYPT('Observacion interna de prueba', @clave_demo, @iv_demo,
                    'pbkdf2_hmac', @sal_aes, '100000'),
        @iv_demo, @sal_aes);

SELECT id_dato, HEX(contenido_cifrado) AS contenido_cifrado,
       HEX(vector_inicializacion) AS vector_inicializacion,
       HEX(sal_cifrado) AS sal_cifrado
FROM dato_cifrado_demo;

SELECT CAST(AES_DECRYPT(contenido_cifrado, @clave_demo, vector_inicializacion,
                        'pbkdf2_hmac', sal_cifrado, '100000') AS CHAR)
       AS contenido_descifrado
FROM dato_cifrado_demo;
SET @clave_demo = NULL;
SET @iv_demo = NULL;
SET @sal_aes = NULL;

-- 8. Bitacora de cambios mediante triggers.
DELIMITER $$
CREATE TRIGGER trg_medicion_insert
AFTER INSERT ON mediciones
FOR EACH ROW
BEGIN
    INSERT INTO bitacora_mediciones (usuario_db, accion, id_medicion, detalle)
    VALUES (USER(), 'INSERT', NEW.id_medicion,
            CONCAT('Medicion creada: ', NEW.largo_sepalo, '/', NEW.ancho_sepalo,
                   '/', NEW.largo_petalo, '/', NEW.ancho_petalo));
END$$

CREATE TRIGGER trg_medicion_update
AFTER UPDATE ON mediciones
FOR EACH ROW
BEGIN
    INSERT INTO bitacora_mediciones (usuario_db, accion, id_medicion, detalle)
    VALUES (USER(), 'UPDATE', NEW.id_medicion,
            CONCAT('Ancho de sepalo: ', OLD.ancho_sepalo, ' -> ', NEW.ancho_sepalo));
END$$

CREATE TRIGGER trg_medicion_delete
AFTER DELETE ON mediciones
FOR EACH ROW
BEGIN
    INSERT INTO bitacora_mediciones (usuario_db, accion, id_medicion, detalle)
    VALUES (USER(), 'DELETE', OLD.id_medicion,
            CONCAT('Medicion eliminada: ', OLD.largo_sepalo, '/', OLD.ancho_sepalo,
                   '/', OLD.largo_petalo, '/', OLD.ancho_petalo));
END$$
DELIMITER ;

-- 8.1. Prueba de auditoria: dos ciclos controlados.
-- Cada ciclo conserva en bitacora INSERT, UPDATE y DELETE de una fila temporal.
START TRANSACTION;
INSERT INTO mediciones
(id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo)
VALUES (1, 5.0, 3.4, 1.5, 0.2);
SET @id_auditoria_1 = LAST_INSERT_ID();
UPDATE mediciones SET ancho_sepalo = 3.6
WHERE id_medicion = @id_auditoria_1;
DELETE FROM mediciones WHERE id_medicion = @id_auditoria_1;
COMMIT;

START TRANSACTION;
INSERT INTO mediciones
(id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo)
VALUES (1, 5.0, 3.4, 1.5, 0.2);
SET @id_auditoria_2 = LAST_INSERT_ID();
UPDATE mediciones SET ancho_sepalo = 3.6
WHERE id_medicion = @id_auditoria_2;
DELETE FROM mediciones WHERE id_medicion = @id_auditoria_2;
COMMIT;

-- 9. Usuarios, roles y permisos.
DROP USER IF EXISTS 'iris_consulta'@'localhost';
DROP USER IF EXISTS 'iris_edicion'@'localhost';
DROP ROLE IF EXISTS 'rol_consulta';
DROP ROLE IF EXISTS 'rol_edicion';

CREATE ROLE 'rol_consulta';
CREATE ROLE 'rol_edicion';

GRANT SELECT ON irisdb.especies TO 'rol_consulta';
GRANT SELECT ON irisdb.mediciones TO 'rol_consulta';

GRANT SELECT ON irisdb.especies TO 'rol_edicion';
GRANT SELECT ON irisdb.mediciones TO 'rol_edicion';
GRANT INSERT, UPDATE, DELETE ON irisdb.mediciones TO 'rol_edicion';
GRANT SELECT, INSERT ON irisdb.usuarios_demo TO 'rol_edicion';
GRANT SELECT ON irisdb.bitacora_mediciones TO 'rol_edicion';

CREATE USER 'iris_consulta'@'localhost' IDENTIFIED BY 'ConsultaIris2026'
    PASSWORD EXPIRE INTERVAL 90 DAY
    FAILED_LOGIN_ATTEMPTS 5 PASSWORD_LOCK_TIME 1;
CREATE USER 'iris_edicion'@'localhost' IDENTIFIED BY 'EdicionIris2026'
    PASSWORD EXPIRE INTERVAL 90 DAY
    FAILED_LOGIN_ATTEMPTS 5 PASSWORD_LOCK_TIME 1;

GRANT 'rol_consulta' TO 'iris_consulta'@'localhost';
GRANT 'rol_edicion' TO 'iris_edicion'@'localhost';
SET DEFAULT ROLE 'rol_consulta' TO 'iris_consulta'@'localhost';
SET DEFAULT ROLE 'rol_edicion' TO 'iris_edicion'@'localhost';

SHOW GRANTS FOR 'iris_consulta'@'localhost';
SHOW GRANTS FOR 'iris_edicion'@'localhost';

-- 10. Consultas de control.
SELECT COUNT(*) AS mediciones_cargadas,
       150 AS mediciones_originales,
       ROUND(COUNT(*) / 150 * 100, 2) AS porcentaje_valido
FROM mediciones;

SELECT COUNT(*) AS total_especies FROM especies;
SELECT COUNT(*) AS registros_bitacora FROM bitacora_mediciones;

-- Evidencias finales de auditoria y conexion.
SELECT *
FROM bitacora_mediciones
ORDER BY id_bitacora DESC
LIMIT 10;

SHOW TRIGGERS;
SHOW SESSION STATUS LIKE 'Ssl_cipher';
