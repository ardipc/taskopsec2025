#!/bin/bash
ID_PESERTA="52"
NAMA="Ahmad Ardiansyah"
APACHE_PORT="80${ID_PESERTA}"
cat > /etc/apache2/sites-available/utara.conf << APACHEEOF
<VirtualHost *:${APACHE_PORT}>
 ServerName utara.sevima.site
 DocumentRoot /var/www/utara
 Header always set X-Owner-By "${NAMA}"
 Header always set X-Served-By "apache2"
 <Directory /var/www/utara>
 Require all granted
 </Directory>
 ErrorLog \${APACHE_LOG_DIR}/utara_error.log
 CustomLog \${APACHE_LOG_DIR}/utara_access.log combined
</VirtualHost>
Listen ${APACHE_PORT}
APACHEEOF
mkdir -p /var/www/utara
echo "Hello World from Utara Site" > /var/www/utara/index.html
a2enmod headers
a2ensite utara.conf
systemctl restart apache2
