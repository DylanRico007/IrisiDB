	#	Time	Action	Message	Duration / Fetch
3	1	12:16:42	CREATE DATABASE IF NOT EXISTS irisdb	1 row(s) affected	0.031 sec
1	2	12:16:49	CREATE DATABASE IF NOT EXISTS irisdb	1 row(s) affected, 1 warning(s):
 1007 Can't create database 'irisdb'; database exists	0.000 sec
3	3	12:16:49	USE irisdb	0 row(s) affected	0.000 sec
3	4	12:16:49	SELECT CURRENT_USER() AS usuario_conectado, DATABASE() AS base_activa
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	5	12:16:49	SHOW SESSION STATUS LIKE 'Ssl_cipher'	1 row(s) returned	0.015 sec / 0.000 sec
1	6	12:16:49	DROP TRIGGER IF EXISTS trg_medicion_insert	0 row(s) affected, 1 warning(s):
 1360 Trigger does not exist	0.015 sec
1	7	12:16:49	DROP TRIGGER IF EXISTS trg_medicion_update	0 row(s) affected, 1 warning(s):
 1360 Trigger does not exist	0.016 sec
1	8	12:16:49	DROP TRIGGER IF EXISTS trg_medicion_delete	0 row(s) affected, 1 warning(s):
 1360 Trigger does not exist	0.000 sec
1	9	12:16:49	DROP TABLE IF EXISTS bitacora_mediciones	0 row(s) affected, 1 warning(s):
 1051 Unknown table 'irisdb.bitacora_mediciones'	0.016 sec
1	10	12:16:49	DROP TABLE IF EXISTS dato_cifrado_demo	0 row(s) affected, 1 warning(s):
 1051 Unknown table 'irisdb.dato_cifrado_demo'	0.000 sec
1	11	12:16:49	DROP TABLE IF EXISTS usuarios_demo	0 row(s) affected, 1 warning(s):
 1051 Unknown table 'irisdb.usuarios_demo'	0.000 sec
1	12	12:16:49	DROP TABLE IF EXISTS mediciones	0 row(s) affected, 1 warning(s):
 1051 Unknown table 'irisdb.mediciones'	0.000 sec
1	13	12:16:49	DROP TABLE IF EXISTS staging_iris	0 row(s) affected, 1 warning(s):
 1051 Unknown table 'irisdb.staging_iris'	0.000 sec
1	14	12:16:49	DROP TABLE IF EXISTS especies	0 row(s) affected, 1 warning(s):
 1051 Unknown table 'irisdb.especies'	0.000 sec
3	15	12:16:49	CREATE TABLE especies (
     id_especie INT AUTO_INCREMENT PRIMARY KEY,
     nombre_especie VARCHAR(30) NOT NULL UNIQUE
 )	0 row(s) affected	0.062 sec
3	16	12:16:49	CREATE TABLE staging_iris (
     id_registro INT AUTO_INCREMENT PRIMARY KEY,
     largo_sepalo VARCHAR(20),
     ancho_sepalo VARCHAR(20),
     largo_petalo VARCHAR(20),
     ancho_petalo VARCHAR(20),
     especie VARCHAR(40),
     origen VARCHAR(10) NOT NULL
 )	0 row(s) affected	0.016 sec
3	17	12:16:49	CREATE TABLE mediciones (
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
 )	0 row(s) affected	0.047 sec
3	18	12:16:49	CREATE TABLE usuarios_demo (
     id_usuario INT AUTO_INCREMENT PRIMARY KEY,
     nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
     sal CHAR(32) NOT NULL,
     clave_hash CHAR(64) NOT NULL
 )	0 row(s) affected	0.031 sec
3	19	12:16:49	CREATE TABLE dato_cifrado_demo (
     id_dato INT AUTO_INCREMENT PRIMARY KEY,
     contenido_cifrado VARBINARY(255) NOT NULL,
     vector_inicializacion BINARY(16) NOT NULL,
     sal_cifrado BINARY(16) NOT NULL
 )	0 row(s) affected	0.031 sec
3	20	12:16:49	CREATE TABLE bitacora_mediciones (
     id_bitacora INT AUTO_INCREMENT PRIMARY KEY,
     fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     usuario_db VARCHAR(100) NOT NULL,
     accion VARCHAR(10) NOT NULL,
     id_medicion INT NOT NULL,
     detalle VARCHAR(255)
 )	0 row(s) affected	0.016 sec
3	21	12:16:49	INSERT INTO especies (nombre_especie) VALUES
 ('Iris-setosa'),
 ('Iris-versicolor'),
 ('Iris-virginica')	3 row(s) affected
 Records: 3  Duplicates: 0  Warnings: 0	0.016 sec
3	22	12:16:49	INSERT INTO staging_iris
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
     ('5.9','3.0','5.1','1.8','Iris-virginica','FUENTE')	150 row(s) affected
 Records: 150  Duplicates: 0  Warnings: 0	0.000 sec
3	23	12:16:49	INSERT INTO staging_iris
 (largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo, especie, origen)
 VALUES
 ('5.1','3.5','1.4','0.2','Iris-setosa','PRUEBA'),
 ('5.0',NULL,'1.5','0.2','Iris-setosa','PRUEBA'),
 ('dato','3.1','1.5','0.2','Iris-setosa','PRUEBA'),
 ('99.9','3.1','1.5','0.2','Iris-setosa','PRUEBA'),
 ('5.0','3.4','1.5','0.2','Iris-desconocida','PRUEBA')	5 row(s) affected
 Records: 5  Duplicates: 0  Warnings: 0	0.000 sec
3	24	12:16:49	SELECT COUNT(*) AS registros_antes FROM staging_iris
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	25	12:16:49	SELECT * FROM staging_iris ORDER BY id_registro LIMIT 15	15 row(s) returned	0.000 sec / 0.000 sec
3	26	12:16:49	SELECT * FROM staging_iris
 WHERE largo_sepalo IS NULL OR ancho_sepalo IS NULL
    OR largo_petalo IS NULL OR ancho_petalo IS NULL
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	27	12:16:49	SELECT * FROM staging_iris
 WHERE (largo_sepalo IS NOT NULL AND largo_sepalo NOT REGEXP '^[0-9]+([.][0-9]+)?$')
    OR (ancho_sepalo IS NOT NULL AND ancho_sepalo NOT REGEXP '^[0-9]+([.][0-9]+)?$')
    OR (largo_petalo IS NOT NULL AND largo_petalo NOT REGEXP '^[0-9]+([.][0-9]+)?$')
    OR (ancho_petalo IS NOT NULL AND ancho_petalo NOT REGEXP '^[0-9]+([.][0-9]+)?$')
 LIMIT 0, 1000	1 row(s) returned	0.016 sec / 0.000 sec
3	28	12:16:49	SELECT * FROM staging_iris
 WHERE (CASE WHEN largo_sepalo REGEXP '^[0-9]+([.][0-9]+)?$'
             THEN CAST(largo_sepalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 4.0 AND 8.0
    OR (CASE WHEN ancho_sepalo REGEXP '^[0-9]+([.][0-9]+)?$'
             THEN CAST(ancho_sepalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 2.0 AND 4.5
    OR (CASE WHEN largo_petalo REGEXP '^[0-9]+([.][0-9]+)?$'
             THEN CAST(largo_petalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 1.0 AND 7.0
    OR (CASE WHEN ancho_petalo REGEXP '^[0-9]+([.][0-9]+)?$'
             THEN CAST(ancho_petalo AS DECIMAL(4,1)) ELSE -1 END) NOT BETWEEN 0.1 AND 2.6
 LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec
3	29	12:16:49	SELECT * FROM staging_iris
 WHERE especie NOT IN ('Iris-setosa','Iris-versicolor','Iris-virginica')
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	30	12:16:49	SELECT largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo, especie,
        COUNT(*) AS repeticiones,
        GROUP_CONCAT(id_registro ORDER BY id_registro) AS ids,
        GROUP_CONCAT(origen ORDER BY id_registro) AS origenes
 FROM staging_iris
 GROUP BY largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo, especie
 HAVING COUNT(*) > 1
 LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec
0	31	12:16:49	DELETE FROM staging_iris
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
   )	Error Code: 1175. You are using safe update mode and you tried to update a table without a WHERE that uses a KEY column. 
 To disable safe mode, toggle the option in Preferences -> SQL Editor and reconnect.	0.000 sec
3	32	12:16:49	SELECT COUNT(*) AS registros_tras_validar FROM staging_iris
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
0	33	12:16:49	DELETE FROM staging_iris
 WHERE origen = 'PRUEBA'
   AND largo_sepalo = '5.1' AND ancho_sepalo = '3.5'
   AND largo_petalo = '1.4' AND ancho_petalo = '0.2'
   AND especie = 'Iris-setosa'	Error Code: 1175. You are using safe update mode and you tried to update a table without a WHERE that uses a KEY column. 
 To disable safe mode, toggle the option in Preferences -> SQL Editor and reconnect.	0.000 sec
3	34	12:16:49	SELECT COUNT(*) AS registros_limpios FROM staging_iris
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	35	12:16:49	INSERT INTO mediciones
 (id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo)
 SELECT e.id_especie,
        CAST(s.largo_sepalo AS DECIMAL(3,1)),
        CAST(s.ancho_sepalo AS DECIMAL(3,1)),
        CAST(s.largo_petalo AS DECIMAL(3,1)),
        CAST(s.ancho_petalo AS DECIMAL(3,1))
 FROM staging_iris AS s
 INNER JOIN especies AS e ON s.especie = e.nombre_especie
 WHERE s.origen = 'FUENTE'
 ORDER BY s.id_registro	150 row(s) affected
 Records: 150  Duplicates: 0  Warnings: 0	0.015 sec
3	36	12:16:49	SELECT COUNT(*) AS total_mediciones FROM mediciones
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	37	12:16:49	SELECT e.nombre_especie, COUNT(*) AS total
 FROM mediciones AS m
 INNER JOIN especies AS e ON m.id_especie = e.id_especie
 GROUP BY e.nombre_especie
 ORDER BY e.id_especie
 LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec
3	38	12:16:49	SELECT * FROM especies
 LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec
3	39	12:16:49	SELECT * FROM mediciones ORDER BY id_medicion LIMIT 20	20 row(s) returned	0.000 sec / 0.000 sec
3	40	12:16:49	SELECT m.id_medicion, e.nombre_especie, m.largo_sepalo, m.ancho_sepalo,
        m.largo_petalo, m.ancho_petalo
 FROM mediciones AS m
 INNER JOIN especies AS e ON m.id_especie = e.id_especie
 ORDER BY e.nombre_especie, m.id_medicion
 LIMIT 0, 1000	150 row(s) returned	0.015 sec / 0.000 sec
3	41	12:16:50	SELECT e.nombre_especie, AVG(m.largo_petalo) AS promedio_largo_petalo
 FROM mediciones AS m
 INNER JOIN especies AS e ON m.id_especie = e.id_especie
 GROUP BY e.nombre_especie
 ORDER BY promedio_largo_petalo DESC
 LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec
3	42	12:16:50	SELECT * FROM mediciones
 WHERE largo_petalo > 5.0
 ORDER BY largo_petalo DESC
 LIMIT 0, 1000	42 row(s) returned	0.000 sec / 0.000 sec
3	43	12:16:50	SELECT e.nombre_especie, AVG(m.largo_petalo) AS promedio
 FROM mediciones AS m
 INNER JOIN especies AS e ON m.id_especie = e.id_especie
 GROUP BY e.nombre_especie
 HAVING AVG(m.largo_petalo) > 3.0
 LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec
3	44	12:16:50	SELECT * FROM mediciones
 WHERE largo_petalo > (SELECT AVG(largo_petalo) FROM mediciones)
 ORDER BY largo_petalo DESC
 LIMIT 0, 1000	93 row(s) returned	0.000 sec / 0.000 sec
3	45	12:16:50	START TRANSACTION	0 row(s) affected	0.000 sec
3	46	12:16:50	INSERT INTO mediciones
 (id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo)
 VALUES (1, 5.0, 3.4, 1.5, 0.2)	1 row(s) affected	0.000 sec
3	47	12:16:50	SET @id_prueba = LAST_INSERT_ID()	0 row(s) affected	0.000 sec
3	48	12:16:50	SELECT * FROM mediciones WHERE id_medicion = @id_prueba
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	49	12:16:50	UPDATE mediciones
 SET ancho_sepalo = 3.6
 WHERE id_medicion = @id_prueba	1 row(s) affected
 Rows matched: 1  Changed: 1  Warnings: 0	0.000 sec
3	50	12:16:50	SELECT * FROM mediciones WHERE id_medicion = @id_prueba
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	51	12:16:50	DELETE FROM mediciones WHERE id_medicion = @id_prueba	1 row(s) affected	0.000 sec
3	52	12:16:50	SELECT * FROM mediciones WHERE id_medicion = @id_prueba
 LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec
3	53	12:16:50	ROLLBACK	0 row(s) affected	0.000 sec
3	54	12:16:50	SELECT COUNT(*) AS total_despues_crud FROM mediciones
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	55	12:16:50	SET block_encryption_mode = 'aes-256-cbc'	0 row(s) affected	0.000 sec
3	56	12:16:50	SET @clave_demo = HEX(RANDOM_BYTES(32))	0 row(s) affected	0.000 sec
3	57	12:16:50	SET @iv_demo = RANDOM_BYTES(16)	0 row(s) affected	0.000 sec
3	58	12:16:50	SET @sal_aes = RANDOM_BYTES(16)	0 row(s) affected	0.000 sec
0	59	12:16:50	INSERT INTO dato_cifrado_demo
 (contenido_cifrado, vector_inicializacion, sal_cifrado)
 VALUES (AES_ENCRYPT('Observacion interna de prueba', @clave_demo, @iv_demo,
                     'pbkdf2_hmac', @sal_aes, '100000'),
         @iv_demo, @sal_aes)	Error Code: 3238. KDF option size is invalid, please provide valid size < 6 bytes and not NULL	0.000 sec
3	60	12:16:50	SELECT id_dato, HEX(contenido_cifrado) AS contenido_cifrado,
        HEX(vector_inicializacion) AS vector_inicializacion,
        HEX(sal_cifrado) AS sal_cifrado
 FROM dato_cifrado_demo
 LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec
3	61	12:16:50	SELECT CAST(AES_DECRYPT(contenido_cifrado, @clave_demo, vector_inicializacion,
                         'pbkdf2_hmac', sal_cifrado, '100000') AS CHAR)
        AS contenido_descifrado
 FROM dato_cifrado_demo
 LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec
3	62	12:16:50	SET @clave_demo = NULL	0 row(s) affected	0.016 sec
3	63	12:16:50	SET @iv_demo = NULL	0 row(s) affected	0.000 sec
3	64	12:16:50	SET @sal_aes = NULL	0 row(s) affected	0.000 sec
3	65	12:16:50	CREATE TRIGGER trg_medicion_insert
 AFTER INSERT ON mediciones
 FOR EACH ROW
 BEGIN
     INSERT INTO bitacora_mediciones (usuario_db, accion, id_medicion, detalle)
     VALUES (USER(), 'INSERT', NEW.id_medicion,
             CONCAT('Medicion creada: ', NEW.largo_sepalo, '/', NEW.ancho_sepalo,
                    '/', NEW.largo_petalo, '/', NEW.ancho_petalo));
 END	0 row(s) affected	0.015 sec
3	66	12:16:50	CREATE TRIGGER trg_medicion_update
 AFTER UPDATE ON mediciones
 FOR EACH ROW
 BEGIN
     INSERT INTO bitacora_mediciones (usuario_db, accion, id_medicion, detalle)
     VALUES (USER(), 'UPDATE', NEW.id_medicion,
             CONCAT('Ancho de sepalo: ', OLD.ancho_sepalo, ' -> ', NEW.ancho_sepalo));
 END	0 row(s) affected	0.000 sec
3	67	12:16:50	CREATE TRIGGER trg_medicion_delete
 AFTER DELETE ON mediciones
 FOR EACH ROW
 BEGIN
     INSERT INTO bitacora_mediciones (usuario_db, accion, id_medicion, detalle)
     VALUES (USER(), 'DELETE', OLD.id_medicion,
             CONCAT('Medicion eliminada: ', OLD.largo_sepalo, '/', OLD.ancho_sepalo,
                    '/', OLD.largo_petalo, '/', OLD.ancho_petalo));
 END	0 row(s) affected	0.000 sec
1	68	12:16:50	-- 9. Usuarios, roles y permisos.
 DROP USER IF EXISTS 'iris_consulta'@'localhost'	0 row(s) affected, 1 warning(s):
 3162 Authorization ID 'iris_consulta'@'localhost' does not exist.	0.031 sec
1	69	12:16:50	DROP USER IF EXISTS 'iris_edicion'@'localhost'	0 row(s) affected, 1 warning(s):
 3162 Authorization ID 'iris_edicion'@'localhost' does not exist.	0.000 sec
1	70	12:16:50	DROP ROLE IF EXISTS 'rol_consulta'	0 row(s) affected, 1 warning(s):
 3162 Authorization ID 'rol_consulta'@'%' does not exist.	0.000 sec
1	71	12:16:50	DROP ROLE IF EXISTS 'rol_edicion'	0 row(s) affected, 1 warning(s):
 3162 Authorization ID 'rol_edicion'@'%' does not exist.	0.000 sec
3	72	12:16:50	CREATE ROLE 'rol_consulta'	0 row(s) affected	0.000 sec
3	73	12:16:50	CREATE ROLE 'rol_edicion'	0 row(s) affected	0.000 sec
3	74	12:16:50	GRANT SELECT ON irisdb.especies TO 'rol_consulta'	0 row(s) affected	0.015 sec
3	75	12:16:50	GRANT SELECT ON irisdb.mediciones TO 'rol_consulta'	0 row(s) affected	0.000 sec
3	76	12:16:50	GRANT SELECT ON irisdb.especies TO 'rol_edicion'	0 row(s) affected	0.000 sec
3	77	12:16:50	GRANT SELECT ON irisdb.mediciones TO 'rol_edicion'	0 row(s) affected	0.000 sec
3	78	12:16:50	GRANT INSERT, UPDATE, DELETE ON irisdb.mediciones TO 'rol_edicion'	0 row(s) affected	0.000 sec
3	79	12:16:50	GRANT SELECT, INSERT ON irisdb.usuarios_demo TO 'rol_edicion'	0 row(s) affected	0.000 sec
3	80	12:16:50	GRANT SELECT ON irisdb.bitacora_mediciones TO 'rol_edicion'	0 row(s) affected	0.000 sec
3	81	12:16:50	CREATE USER 'iris_consulta'@'localhost' IDENTIFIED BY RANDOM PASSWORD
     PASSWORD EXPIRE INTERVAL 90 DAY
     FAILED_LOGIN_ATTEMPTS 5 PASSWORD_LOCK_TIME 1	1 row(s) returned	0.000 sec / 0.000 sec
3	82	12:16:50	CREATE USER 'iris_edicion'@'localhost' IDENTIFIED BY RANDOM PASSWORD
     PASSWORD EXPIRE INTERVAL 90 DAY
     FAILED_LOGIN_ATTEMPTS 5 PASSWORD_LOCK_TIME 1	1 row(s) returned	0.000 sec / 0.000 sec
3	83	12:16:50	GRANT 'rol_consulta' TO 'iris_consulta'@'localhost'	0 row(s) affected	0.000 sec
3	84	12:16:50	GRANT 'rol_edicion' TO 'iris_edicion'@'localhost'	0 row(s) affected	0.000 sec
3	85	12:16:50	SET DEFAULT ROLE 'rol_consulta' TO 'iris_consulta'@'localhost'	0 row(s) affected	0.000 sec
3	86	12:16:50	SET DEFAULT ROLE 'rol_edicion' TO 'iris_edicion'@'localhost'	0 row(s) affected	0.000 sec
3	87	12:16:50	SHOW GRANTS FOR 'iris_consulta'@'localhost'	2 row(s) returned	0.000 sec / 0.000 sec
3	88	12:16:50	SHOW GRANTS FOR 'iris_edicion'@'localhost'	2 row(s) returned	0.000 sec / 0.000 sec
3	89	12:16:50	SELECT COUNT(*) AS mediciones_cargadas,
        150 AS mediciones_originales,
        ROUND(COUNT(*) / 150 * 100, 2) AS porcentaje_valido
 FROM mediciones
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	90	12:16:50	SELECT COUNT(*) AS total_especies FROM especies
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
3	91	12:16:50	SELECT COUNT(*) AS registros_bitacora FROM bitacora_mediciones
 LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
