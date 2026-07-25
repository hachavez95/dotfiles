#!/bin/bash

sudo -v

# Sitios habilitados.
files='/etc/apache2/sites-enabled/*.conf'

# Recorremos los archivos de configuración de todos los sitios habilitados.
for file in $files; do
    serverName=$(grep "ServerName" $file | awk '{print $2}')
    linea="127.0.0.1    $serverName # host virtual de Apache"
    sudo sed -i "1s/^/$linea\n/" /etc/hosts
    # echo "127.0.0.1    $serverName" | sudo tee -a /etc/hosts >/dev/null
done

echo "Se agregaron los ServerNames al archivo /etc/hosts"
