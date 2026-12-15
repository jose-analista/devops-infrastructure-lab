#!/bin/bash

BACKUP_DIR="/tmp/db_backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
DB_NAME="laravel_db"
DB_USER="laravel_user"
DB_PASSWORD="laravelpassword"

echo "🔄 Iniciando respaldo de: $DB_NAME"

mkdir -p $BACKUP_DIR

# Respaldo de base de datos
mysqldump -u $DB_USER -p$DB_PASSWORD $DB_NAME > $BACKUP_DIR/backup_$DATE.sql

echo "✅ Respaldo creado: $BACKUP_DIR/backup_$DATE.sql"
echo "📦 (En producción, aquí subirías a Google Cloud Storage con gsutil)"

# Eliminar respaldos antiguos (más de 7 días)
find $BACKUP_DIR -name "backup_*.sql" -mtime +7 -delete
echo "🗑️ Respaldo antiguos eliminados"
