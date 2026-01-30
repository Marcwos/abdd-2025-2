# Evidencia de Replicación Bidireccional

**Estudiante:** Jeremy Delgado  
**Cédula:** 1317088571  
**Fecha:** Enero 29, 2026

## Descripción

Esta carpeta contiene las capturas de pantalla que demuestran el correcto funcionamiento de la replicación bidireccional entre las bases de datos PostgreSQL (América) y MySQL (Europa) usando SymmetricDS.

## Evidencias Requeridas

### 1. INSERT: PostgreSQL → MySQL
**Archivo:** `01_insert_pg_to_mysql.png`

Captura que muestra:
- Inserción de un producto en PostgreSQL (América)
- Verificación de que el mismo producto aparece en MySQL (Europa)

Comandos usados:
```bash
# Insertar en PostgreSQL
docker exec -i postgres-america psql -U symmetricds -d globalshop -c "INSERT INTO products ..."

# Verificar en MySQL
docker exec -i mysql-europe mysql -u symmetricds -psymmetricds globalshop -e "SELECT * FROM products WHERE ..."
```

### 2. INSERT: MySQL → PostgreSQL
**Archivo:** `02_insert_mysql_to_pg.png`

Captura que muestra:
- Inserción de un cliente en MySQL (Europa)
- Verificación de que el mismo cliente aparece en PostgreSQL (América)

Comandos usados:
```bash
# Insertar en MySQL
docker exec -i mysql-europe mysql -u symmetricds -psymmetricds globalshop -e "INSERT INTO customers ..."

# Verificar en PostgreSQL
docker exec -i postgres-america psql -U symmetricds -d globalshop -c "SELECT * FROM customers WHERE ..."
```

### 3. UPDATE Bidireccional
**Archivo:** `03_update_bidireccional.png`

Captura que muestra:
- Actualización de un registro en una base de datos
- Verificación de que el cambio se refleja en la otra base de datos

Comandos usados:
```bash
# Actualizar en una BD
docker exec -i postgres-america psql -U symmetricds -d globalshop -c "UPDATE products SET base_price = ... WHERE ..."

# Verificar cambio replicado
docker exec -i mysql-europe mysql -u symmetricds -psymmetricds globalshop -e "SELECT * FROM products WHERE ..."
```

### 4. DELETE Bidireccional
**Archivo:** `04_delete_bidireccional.png`

Captura que muestra:
- Eliminación de un registro en una base de datos
- Verificación de que el registro también fue eliminado en la otra base de datos

Comandos usados:
```bash
# Eliminar en una BD
docker exec -i mysql-europe mysql -u symmetricds -psymmetricds globalshop -e "DELETE FROM customers WHERE ..."

# Verificar eliminación replicada
docker exec -i postgres-america psql -U symmetricds -d globalshop -c "SELECT COUNT(*) FROM customers WHERE ..."
```

## Notas

- Todas las capturas deben mostrar claramente la fecha/hora de ejecución
- Se recomienda incluir el comando ejecutado en la captura
- Las capturas deben mostrar resultados exitosos de la replicación
- Formato recomendado: PNG con buena resolución

## Valor de esta sección

**20 puntos** de la calificación total (calificación manual por el profesor)
