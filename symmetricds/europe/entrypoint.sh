#!/bin/bash
set -e

echo "============================================"
echo "SymmetricDS Europe - Automated Setup"
echo "============================================"

# Esperar a que MySQL esté listo
echo "Waiting for MySQL..."
until mysqladmin ping -h"$DB_HOST" -u"$DB_USER" -p"$POSTGRES_PASSWORD" --silent 2>/dev/null; do
  echo "MySQL is unavailable - sleeping"
  sleep 2
done

echo "MySQL is up!"

# Esperar a que el nodo America esté listo
echo "Waiting for America node..."
for i in {1..120}; do
  if curl -s http://symmetricds-america:31415/sync/america > /dev/null 2>&1; then
    echo "America node is ready!"
    break
  fi
  echo "Waiting for America node... ($i/120)"
  sleep 2
done

# Iniciar SymmetricDS (se registrará automáticamente con America)
echo "Starting SymmetricDS engine..."
echo "Auto-registration with America will happen automatically..."

exec /opt/symmetric-ds/bin/sym
