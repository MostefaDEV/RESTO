#!/bin/sh
set -e

# Listen on the port the host gives us (Render sets PORT), 80 by default
PORT="${PORT:-80}"
sed -i "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
sed -i "s/<VirtualHost \*:[0-9]*>/<VirtualHost *:${PORT}>/" /etc/apache2/sites-available/000-default.conf

# Site address for password reset emails (Render sets RENDER_EXTERNAL_URL)
export SITE_URL="${SITE_URL:-${RENDER_EXTERNAL_URL:-http://localhost}}"

# Database password: random each start unless one is given
export DB_PASS="${DB_PASS:-$(head -c 16 /dev/urandom | od -An -tx1 | tr -d ' \n')}"

# Start MariaDB
mkdir -p /run/mysqld && chown mysql:mysql /run/mysqld
if [ ! -d /var/lib/mysql/mysql ]; then
  mysql_install_db --user=mysql --datadir=/var/lib/mysql >/dev/null
fi
mysqld_safe >/dev/null 2>&1 &
for i in $(seq 1 30); do
  mysqladmin ping >/dev/null 2>&1 && break
  sleep 1
done

# Create the database and its user, and load the tables the first time
if [ ! -d "/var/lib/mysql/${DB_NAME}" ]; then
  mysql -e "CREATE DATABASE \`${DB_NAME}\`"
  mysql "${DB_NAME}" < /docker/database.sql
  echo "Database ${DB_NAME} created from database.sql"
fi
mysql -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';
          ALTER USER '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';
          GRANT ALL ON \`${DB_NAME}\`.* TO '${DB_USER}'@'127.0.0.1';
          FLUSH PRIVILEGES;"

echo "Starting Apache on port ${PORT}"
exec apache2ctl -D FOREGROUND
