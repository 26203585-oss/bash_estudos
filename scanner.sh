#!/bin/bash
echo "--- ESCANEANDO A REDE LOCAL ---"

for numero in {1..254}
do
    ping -c 1 -W 1 192.168.0.$numero > /dev/null
    
    if [ $? -eq 0 ]; then
        echo "O dispositivo 192.168.0.$numero está VIVO!"
    fi
done
