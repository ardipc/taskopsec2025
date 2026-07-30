#!/bin/bash
ID_PESERTA="52"
NAMA="Ahmad Ardiansyah"
NGINX_PORT="81${ID_PESERTA}"
cat > /etc/nginx/sites-available/timur << NGINXEOF
server {
 listen ${NGINX_PORT};
 server_name timur.sevima.site;
 root /var/www/timur;
 index index.html;
 add_header X-Owner-By "${NAMA}" always;
 add_header X-Served-By "nginx" always;
 location / {
 try_files \$uri \$uri/ =404;
 }
}
NGINXEOF
mkdir -p /var/www/timur
echo "Hello World from Timur Site" > /var/www/timur/index.html
ln -sf /etc/nginx/sites-available/timur /etc/nginx/sites-enabled/
systemctl restart nginx
