IRISDB - TRABAJO INTEGRADOR DE BASES DE DATOS

ARCHIVOS
- docs/: reporte PDF y fuente LaTeX.
- sql/IrisDB_Integrador.sql: estructura, datos, ETL y seguridad.
- src/crud_irisdb.py: conexión y pruebas CRUD.
- assets/: logotipos de portada.

REQUISITOS
- MySQL Server 8.0.30 o superior y MySQL Workbench.
- Python 3 y mysql-connector-python para las pruebas CRUD.

EJECUCION
1. Ejecutar sql/IrisDB_Integrador.sql en Workbench con una cuenta administradora.
2. Guardar de forma privada las contraseñas aleatorias que MySQL genera para iris_consulta e iris_edicion.
3. Configurar IRIS_HOST, IRIS_PORT, IRIS_DB, IRIS_USER e IRIS_PASSWORD.
4. Instalar el conector: pip install mysql-connector-python
5. Ejecutar src/crud_irisdb.py con alguno de estos comandos:
   crear | leer ID | actualizar ID | borrar ID | errores | inyeccion | hash | permisos.

Para permisos, configurar IRIS_RO_PASSWORD con la contraseña de iris_consulta. Esta variable es independiente de IRIS_PASSWORD; el programa no reutiliza la contraseña de edición.

La evidencia de conexión segura se obtiene con SHOW SESSION STATUS LIKE 'Ssl_cipher'.
El reporte contiene 24 espacios para capturas. Las cinco filas de prueba ETL no pertenecen a los 150 registros originales.

El script elimina y recrea los objetos de irisdb. Antes de repetir su ejecucion, conserva cualquier informacion que necesites.
