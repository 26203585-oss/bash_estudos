#!/bin/bash
clear
echo "--- RELATÓRIO DE AUDITORIA ---"
date
echo "------------------------------"

# Pega o uptime e divide por 60 (arredondado)
UP=$(cat /proc/uptime | awk '{print int($1/60)}')
echo "Sistema ligado há: $UP minutos."

# Lógica para verificar o SSH (Dica: use grep no lsof)
if sudo lsof -i :22 > /dev/null; then
    echo "STATUS: [PERIGO] SSH está ATIVO e ouvindo!"
else
    echo "STATUS: [SEGURO] SSH está desativado."
fi
echo "------------------------------"
