cat >> /etc/security/limits.conf << EOF
sevima-adm* soft nproc 1024
sevima-adm* hard nproc 2048
sevima-adm* soft nofile 4096
sevima-adm* hard nofile 8192
EOF
