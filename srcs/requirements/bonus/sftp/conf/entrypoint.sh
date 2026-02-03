#!/bin/bash
set -e

SSHD_CONFIG=/etc/ssh/sshd_config

PASSWORD=$(cat "$PASSWORD_FILE")

if ! getent group sftpusers >/dev/null; then
    groupadd sftpusers
fi

if ! id "$SFTP_USER" >/dev/null 2>&1; then
    useradd -m -g sftpusers -s /bin/false "$SFTP_USER"
    echo "$SFTP_USER:$PASSWORD" | chpasswd
else
    echo "$SFTP_USER:$PASSWORD" | chpasswd
fi

chown -R root:sftpusers "${STATIC_WEBSITE_ROOT}"
chmod 775 "${STATIC_WEBSITE_ROOT}"

cp "$SSHD_CONFIG" "${SSHD_CONFIG}.bak"

if grep -q "^Subsystem.*sftp" "$SSHD_CONFIG"; then
    sed -i 's|^Subsystem.*sftp.*|Subsystem sftp internal-sftp|' "$SSHD_CONFIG"
else
    echo "Subsystem sftp internal-sftp" >> "$SSHD_CONFIG"
fi

sed -i '/^Match Group sftpusers/,/^$/d' "$SSHD_CONFIG"

cat <<EOF >> "$SSHD_CONFIG"
Match Group sftpusers
    X11Forwarding no
    AllowTcpForwarding no
    PermitTTY no
    PermitTunnel no
    ForceCommand internal-sftp -d ${STATIC_WEBSITE_ROOT}
    ChrootDirectory ${WEB_CONTENT_DIR}
EOF

echo "sftp starting"
exec /usr/sbin/sshd -D