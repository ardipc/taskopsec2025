#!/bin/bash
CA_DIR="/root/taskopsec2025/ca"
mkdir -p $CA_DIR/{certs,private,newcerts}
chmod 700 $CA_DIR/private
touch $CA_DIR/index.txt
echo 1000 > $CA_DIR/serial
# OpenSSL config
cat > $CA_DIR/openssl.cnf << 'CAEOF'
[ ca ]
default_ca = CA_default
[ CA_default ]
dir = /root/taskopsec2025/ca
certs = $dir/certs
new_certs_dir = $dir/newcerts
database = $dir/index.txt
serial = $dir/serial
private_key = $dir/private/cacert.key
certificate = $dir/certs/cacert.pem
default_md = sha256
default_days = 3650
policy = policy_strict
[ policy_strict ]
countryName = match
organizationName = match
commonName = supplied
[ req ]
default_bits = 4096
string_mask = utf8only
default_md = sha256
[ req_distinguished_name ]
countryName_default = ID
organizationName_default = PT. Sentra Vidya Utama
commonName_default = SEVIMA CA
CAEOF

# Generate Root CA private key + self-signed cert
openssl genrsa -out $CA_DIR/private/cacert.key 4096
chmod 600 $CA_DIR/private/cacert.key
openssl req -x509 -new -nodes \
 -key $CA_DIR/private/cacert.key \
 -sha256 -days 3650 \
 -out $CA_DIR/certs/cacert.pem \
 -subj "/C=ID/O=PT. Sentra Vidya Utama/CN=SEVIMA CA" \
 -config $CA_DIR/openssl.cnf
echo "Root CA created — cacert.pem + cacert.key"
