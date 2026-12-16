# Runs the website (Apache + PHP) and its database (MariaDB) in one container.
# Made for quick demos, for example on Render's free plan. The database starts
# fresh from database.sql every time the container starts.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends apache2 libapache2-mod-php php-mysql mariadb-server \
 && rm -rf /var/lib/apt/lists/* /var/www/html/index.html \
 && ln -sf /dev/stdout /var/log/apache2/access.log \
 && ln -sf /dev/stderr /var/log/apache2/error.log

COPY docker/mariadb-small.cnf /etc/mysql/mariadb.conf.d/99-small.cnf
COPY docker/start.sh /usr/local/bin/start.sh
COPY database.sql /docker/database.sql
COPY . /var/www/html/
RUN rm -rf /var/www/html/docker /var/www/html/Dockerfile /var/www/html/database.sql \
 && chown -R www-data:www-data /var/www/html \
 && chmod +x /usr/local/bin/start.sh

ENV DB_HOST=127.0.0.1 DB_USER=resto DB_NAME=restaurentms
CMD ["/usr/local/bin/start.sh"]
