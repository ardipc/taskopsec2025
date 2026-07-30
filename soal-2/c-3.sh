#!/bin/bash
ID_PESERTA="52"
HTTPS_PORT="443${ID_PESERTA}"
CA_DIR="/root/taskopsec2025/ca"
BARAT_KEY="$CA_DIR/private/barat_sevima_site.key"
BARAT_CRT="$CA_DIR/certs/barat_sevima_site.crt"
BARAT_BUNDLE="$CA_DIR/certs/barat_bundle.crt"
# Gabung cert + CA cert (full chain untuk browser)
cat "$BARAT_CRT" "$CA_DIR/certs/cacert.pem" > "$BARAT_BUNDLE"
cat > /etc/nginx/sites-available/barat << BARATNGX
# HTTP → HTTPS redirect
server {
 listen 80;
 server_name barat.sevima.site;
 return 301 https://\$host:${HTTPS_PORT}\$request_uri;
}
# HTTPS
server {
 listen ${HTTPS_PORT} ssl;
 server_name barat.sevima.site;
 ssl_certificate ${BARAT_BUNDLE};
 ssl_certificate_key ${BARAT_KEY};
 root /var/www/barat;
 index index.html;
 location / {
 try_files \$uri \$uri/ =404;
 }
}
BARATNGX
mkdir -p /var/www/barat
echo "Hello World from Barat Site (HTTPS)" > /var/www/barat/index.html
ln -sf /etc/nginx/sites-available/barat /etc/nginx/sites-enabled/
systemctl restart nginx
