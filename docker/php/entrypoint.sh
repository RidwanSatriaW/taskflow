#!/bin/sh
#!/bin/sh

set -e

echo "=== Development Entrypoint ==="

mkdir -p storage/logs
mkdir -p bootstrap/cache

chown -R www-data:www-data storage bootstrap/cache
chmod -R 775 storage bootstrap/cache

if [ ! -f .env ]; then
    echo "Creating .env ..."
    cp .env.example .env
fi

if [ ! -d vendor ]; then
    echo "Installing Composer dependencies..."
    composer install
fi

if ! grep -q "^APP_KEY=base64:" .env; then
    echo "Generating APP_KEY..."
    php artisan key:generate --force
fi

exec "$@"