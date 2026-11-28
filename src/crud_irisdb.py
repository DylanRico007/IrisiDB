import os
import sys
import getpass
import secrets
import hashlib
import hmac

import mysql.connector
from mysql.connector import Error

ITERACIONES = 600_000

def conectar(usuario=None, clave=None):
    if usuario is None:
        usuario = os.getenv("IRIS_USER", "iris_edicion")
        clave = clave if clave is not None else os.getenv("IRIS_PASSWORD")
    elif clave is None:
        raise RuntimeError("Configura IRIS_RO_PASSWORD para la cuenta de consulta.")

    if not clave:
        raise RuntimeError("Falta la contraseña de la cuenta indicada.")

    return mysql.connector.connect(
        host=os.getenv("IRIS_HOST", "127.0.0.1"),
        port=int(os.getenv("IRIS_PORT", "3306")),
        database=os.getenv("IRIS_DB", "irisdb"),
        user=usuario,
        password=clave,
        autocommit=False,
        connection_timeout=5
    )


def identidad(con):
    cur = con.cursor()
    try:
        cur.execute("SELECT CURRENT_USER(), DATABASE(), VERSION()")
        usuario, base, version = cur.fetchone()
        print(f"Usuario: {usuario} | Base: {base} | MySQL: {version}")
        cur.execute("SHOW SESSION STATUS LIKE 'Ssl_cipher'")
        fila = cur.fetchone()
        cifrado = fila[1] if fila and fila[1] else "No activo"
        print("Cifrado TLS:", cifrado)
    finally:
        cur.close()


def crear(con):
    cur = con.cursor()
    try:
        cur.execute(
            "INSERT INTO mediciones "
            "(id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo) "
            "VALUES (%s, %s, %s, %s, %s)",
            (1, 5.0, 3.4, 1.5, 0.2)
        )
        con.commit()
        print("Registro creado. ID:", cur.lastrowid)
        return cur.lastrowid
    except Error:
        con.rollback()
        raise
    finally:
        cur.close()


def leer(con, id_medicion):
    cur = con.cursor()
    try:
        cur.execute(
            "SELECT m.id_medicion, e.nombre_especie, m.largo_sepalo, "
            "m.ancho_sepalo, m.largo_petalo, m.ancho_petalo "
            "FROM mediciones m JOIN especies e ON m.id_especie = e.id_especie "
            "WHERE m.id_medicion = %s",
            (id_medicion,)
        )
        filas = cur.fetchall()
        for fila in filas:
            print(fila)
        if not filas:
            print("No se encontro el registro.")
    except Error:
        con.rollback()
        raise
    finally:
        cur.close()


def actualizar(con, id_medicion):
    cur = con.cursor()
    try:
        cur.execute(
            "UPDATE mediciones SET ancho_sepalo = %s WHERE id_medicion = %s",
            (3.6, id_medicion)
        )
        con.commit()
        print("Filas actualizadas:", cur.rowcount)
    except Error:
        con.rollback()
        raise
    finally:
        cur.close()
    leer(con, id_medicion)


def borrar(con, id_medicion):
    cur = con.cursor()
    try:
        cur.execute("DELETE FROM mediciones WHERE id_medicion = %s", (id_medicion,))
        con.commit()
        print("Filas eliminadas:", cur.rowcount)
    except Error:
        con.rollback()
        raise
    finally:
        cur.close()


def total(con):
    cur = con.cursor()
    try:
        cur.execute("SELECT COUNT(*) FROM mediciones")
        return cur.fetchone()[0]
    finally:
        cur.close()


def probar_restricciones(con):
    casos = [
        ("Llave foranea", (999, 5.0, 3.4, 1.5, 0.2)),
        ("CHECK", (1, 99.9, 3.4, 1.5, 0.2))
    ]
    sql = (
        "INSERT INTO mediciones "
        "(id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo) "
        "VALUES (%s, %s, %s, %s, %s)"
    )
    for nombre, datos in casos:
        cur = con.cursor()
        try:
            cur.execute(sql, datos)
            con.rollback()
            print(nombre + ": la fila fue aceptada; revisar la restriccion.")
        except Error as error:
            con.rollback()
            print(f"{nombre}: rechazada (error {error.errno}).")
        finally:
            cur.close()


def contar_especie(con, especie, parametrizada=True):
    cur = con.cursor()
    try:
        sql = (
            "SELECT COUNT(*) FROM mediciones m "
            "JOIN especies e ON m.id_especie = e.id_especie "
        )
        if parametrizada:
            cur.execute(sql + "WHERE e.nombre_especie = %s", (especie,))
        else:
            cur.execute(sql + f"WHERE e.nombre_especie = '{especie}'")
        return cur.fetchone()[0]
    finally:
        cur.close()


def prueba_inyeccion(con):
    entrada = "x' OR '1'='1"
    print("Consulta concatenada:", contar_especie(con, entrada, False))
    print("Consulta parametrizada:", contar_especie(con, entrada, True))


def hash_demo(con):
    clave = getpass.getpass("Clave de prueba: ")
    if not clave:
        print("No se ingreso una clave.")
        return

    registros = []
    cur = con.cursor()
    try:
        for _ in range(2):
            nombre = "prueba_" + secrets.token_hex(4)
            sal = secrets.token_bytes(16)
            huella = hashlib.pbkdf2_hmac(
                "sha256", clave.encode("utf-8"), sal, ITERACIONES
            ).hex()
            cur.execute(
                "INSERT INTO usuarios_demo (nombre_usuario, sal, clave_hash) "
                "VALUES (%s, %s, %s)",
                (nombre, sal.hex(), huella)
            )
            registros.append((nombre, sal, huella))
        con.commit()
    except Error:
        con.rollback()
        raise
    finally:
        cur.close()

    print("PBKDF2-HMAC-SHA256 | Iteraciones:", ITERACIONES)
    print("La misma clave se proceso con dos sales distintas.")
    for nombre, sal, huella in registros:
        print(f"{nombre} | sal: {sal.hex()}")
        print("Hash:", huella)
    verificado = hashlib.pbkdf2_hmac(
        "sha256", clave.encode("utf-8"), registros[0][1], ITERACIONES
    ).hex()
    print("Hashes distintos:", registros[0][2] != registros[1][2])
    print("Verificacion:", hmac.compare_digest(verificado, registros[0][2]))


def prueba_permisos():
    usuario = os.getenv("IRIS_RO_USER", "iris_consulta")
    clave = os.getenv("IRIS_RO_PASSWORD")
    if not clave:
        raise RuntimeError(
            "Configura IRIS_RO_PASSWORD con la contraseña de iris_consulta."
        )

    con = conectar(usuario, clave)
    try:
        identidad(con)
        print("Consulta permitida:", total(con))
        cur = con.cursor()
        try:
            cur.execute(
                "INSERT INTO mediciones "
                "(id_especie, largo_sepalo, ancho_sepalo, largo_petalo, ancho_petalo) "
                "VALUES (1, 5.0, 3.4, 1.5, 0.2)"
            )
            con.rollback()
            print("La cuenta tiene permiso de escritura.")
        except Error as error:
            con.rollback()
            print(f"Escritura denegada: error {error.errno}.")
        finally:
            cur.close()
    finally:
        con.close()


def main():
    if len(sys.argv) < 2:
        print("Uso: crear | leer ID | actualizar ID | borrar ID | errores | inyeccion | hash | permisos")
        return

    operacion = sys.argv[1].lower()
    con = None
    try:
        if operacion == "permisos":
            prueba_permisos()
            return

        if operacion in ("leer", "actualizar", "borrar"):
            if len(sys.argv) < 3:
                raise ValueError(f"La operacion '{operacion}' requiere un ID.")
            try:
                id_medicion = int(sys.argv[2])
            except ValueError:
                raise ValueError("El ID debe ser un numero entero.") from None
        else:
            id_medicion = None

        con = conectar()
        identidad(con)
        if operacion == "crear":
            crear(con)
        elif operacion == "leer":
            leer(con, id_medicion)
        elif operacion == "actualizar":
            actualizar(con, id_medicion)
        elif operacion == "borrar":
            borrar(con, id_medicion)
        elif operacion == "errores":
            probar_restricciones(con)
        elif operacion == "inyeccion":
            prueba_inyeccion(con)
        elif operacion == "hash":
            hash_demo(con)
        else:
            raise ValueError("Operacion no reconocida.")
    except (Error, RuntimeError, ValueError) as error:
        if con and con.is_connected():
            con.rollback()
        print("Proceso no completado:", error)
        raise SystemExit(1) from None
    finally:
        if con and con.is_connected():
            con.close()


if __name__ == "__main__":
    main()
