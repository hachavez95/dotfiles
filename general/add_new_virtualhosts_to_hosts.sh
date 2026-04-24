#!/bin/bash

sudo -v

# Sitios habilitados.
files='/etc/apache2/sites-enabled/*.conf'

for file in $files; do
    serverName=$(grep "ServerName" $file | awk '{print $2}')
    echo "127.0.0.1    $serverName" | sudo tee -a /etc/hosts >/dev/null
done

echo "Se agregaron los ServerNames al archivo /etc/hosts"
