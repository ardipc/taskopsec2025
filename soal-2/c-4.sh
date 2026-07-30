#!/bin/bash
ID_PESERTA="52"
APACHE_PORT="80${ID_PESERTA}"
NGINX_PORT="81${ID_PESERTA}"
CA_DIR="/root/taskopsec2025/ca"
# Buat fullchain bundle untuk HAProxy
WWW_BUNDLE="$CA_DIR/certs/www_bundle.pem"
cat "$CA_DIR/certs/www_sevima_site.crt" \
 "$CA_DIR/certs/cacert.pem" > "$WWW_BUNDLE"
cat "$CA_DIR/private/www_sevima_site.key" >> "$WWW_BUNDLE"
cat > /etc/haproxy/haproxy.cfg << HAPROXYCFG
global
 log /dev/log local0
 maxconn 4096
defaults
 mode http
 option httplog
 timeout connect 5s
 timeout client 30s
 timeout server 30s
frontend www_frontend_http
 bind *:80
 default_backend www_backend
frontend www_frontend_https
 bind *:443 ssl crt ${WWW_BUNDLE}
 default_backend www_backend
backend www_backend
 balance roundrobin
 server utara 127.0.0.1:${APACHE_PORT} check
 server timur 127.0.0.1:${NGINX_PORT} check
HAPROXYCFG
systemctl restart haproxy
