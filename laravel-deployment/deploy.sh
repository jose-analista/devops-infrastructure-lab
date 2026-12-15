#!/bin/bash

echo "🚀 Iniciando despliegue seguro de Laravel..."

# Poner en modo mantenimiento
echo "🔧 Activando modo mantenimiento..."
php artisan down

# Actualizar dependencias
echo "📦 Instalando dependencias optimizadas..."
composer install --no-dev --optimize-autoloader

# Limpiar y cachear
echo "⚡ Optimizando caché..."
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Migraciones
echo "🗄️ Ejecutando migraciones..."
php artisan migrate --force

# Activar sitio
echo "✅ Desactivando modo mantenimiento..."
php artisan up

echo "🎉 Despliegue completado exitosamente."
