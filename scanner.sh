#!/bin/bash

echo "--- ESCANEANDO A REDE LOCAL ---"

# 1. Altere o laço para contar de 1 até 254 (use {1..254})
for numero in {1..254}
do
    # 2. Roda o ping em silêncio usando a variável $numero no final do IP
    ping -c 1 192.168.0.$numero > /dev/null
    
    # 3. Se ($?) for igual (-eq) a 0, significa que o dispositivo respondeu!
    if [ $? -eq 0 ]; then
        echo "O dispositivo 192.168.0.$numero está VIVO!"
    fi
done
