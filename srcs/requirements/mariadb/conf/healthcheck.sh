#!/bin/bash
PASSWORD=$(cat /run/secrets/password)
mysqladmin ping -h 127.0.0.1 -u root --password="$PASSWORD"