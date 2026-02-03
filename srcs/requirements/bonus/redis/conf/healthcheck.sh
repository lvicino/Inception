#!/bin/bash
set -e  # Exit if any command fails

PASSWORD=$(cat $PASSWORD_FILE)

if redis-cli -a "$PASSWORD" ping | grep -q "PONG"; then
  exit 0
else
  exit 1
fi