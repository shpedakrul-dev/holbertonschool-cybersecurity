#!/bin/bash
# Makes logs in directory $1 readable by group $2, now and after rotation
mkdir -p "$1"
chown root:"$2" "$1"
chmod 2750 "$1"
cat > /etc/logrotate.d/app << EOF
${1%/}/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    delaycompress
    create 0640 root $2
}
EOF
chmod 644 /etc/logrotate.d/app
