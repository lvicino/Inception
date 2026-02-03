#!/bin/sh
set -eu  # Exit on error and treat unset variables as errors

PASSWORD=$(cat "$PASSWORD_FILE")

ftp -inv <<EOF | grep "226"
open localhost
user $VSFTPD_USER $PASSWORD
ls
bye
EOF
