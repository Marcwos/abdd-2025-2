#!/bin/bash
set -e

echo "============================================"
echo "SymmetricDS America - Automated Setup"
echo "============================================"

# Esperar a que PostgreSQL esté listo
echo "Waiting for PostgreSQL..."
until PGPASSWORD=$POSTGRES_PASSWORD psql -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME" -c '\q' 2>/dev/null; do
  echo "PostgreSQL is unavailable - sleeping"
  sleep 2
done

echo "PostgreSQL is up!"

# Iniciar SymmetricDS en background
echo "Starting SymmetricDS engine..."
/opt/symmetric-ds/bin/sym &
SYM_PID=$!

# Esperar a que SymmetricDS esté listo (puerto 31415)
echo "Waiting for SymmetricDS to start..."
for i in {1..60}; do
  if curl -s http://localhost:31415/sync/america > /dev/null 2>&1; then
    echo "SymmetricDS is ready!"
    break
  fi
  echo "Waiting for SymmetricDS... ($i/60)"
  sleep 2
done

# Ejecutar el SQL de configuración
echo "Executing america-setup.sql..."
PGPASSWORD=$POSTGRES_PASSWORD psql -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME" -f /opt/symmetric-ds/engines/america-setup.sql

if [ $? -eq 0 ]; then
  echo "Configuration SQL executed successfully!"
else
  echo "Warning: SQL execution may have failed, but continuing..."
fi

echo "============================================"
echo "America node setup complete!"
echo "============================================"

# Mantener el contenedor corriendo
wait $SYM_PID
