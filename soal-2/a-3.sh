# SSH verbose logging
sed -i 's/^#LogLevel INFO/LogLevel VERBOSE/' /etc/ssh/sshd_config
systemctl daemon-reload
systemctl restart ssh.socket

# Audit bash — semua command user tercatat di syslog
cat >> /etc/bash.bashrc << 'EOF'
export PROMPT_COMMAND='RETRN_VAL=$?;logger -p local6.debug "$(whoami) [$$] $(history 1 | sed "s/^[ ]*[0-9]\+[ ]*//" ) [$RETRN_VAL]"'
EOF
