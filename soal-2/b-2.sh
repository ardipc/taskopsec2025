CA_DIR="/root/taskopsec2025/ca"
DOMAINS=("www.sevima.site" "utara.sevima.site" "timur.sevima.site" "barat.sevima.site")
for DOMAIN in "${DOMAINS[@]}"; do
 KEY_FILE="$CA_DIR/private/${DOMAIN//./_}.key"
 CSR_FILE="$CA_DIR/certs/${DOMAIN//./_}.csr"
 CRT_FILE="$CA_DIR/certs/${DOMAIN//./_}.crt"
 # Private key
 openssl genrsa -out "$KEY_FILE" 2048
 # CSR
 openssl req -new -key "$KEY_FILE" -out "$CSR_FILE" \
   -subj "/C=ID/O=PT. Sentra Vidya Utama/CN=${DOMAIN}"
 # Sign dengan Root CA
 openssl x509 -req -in "$CSR_FILE" \
   -CA $CA_DIR/certs/cacert.pem \
   -CAkey $CA_DIR/private/cacert.key \
   -CAcreateserial \
   -out "$CRT_FILE" \
   -days 365 -sha256
 echo " $DOMAIN — certificate issued"
done
