#!/bin/bash

# 1. Cria uma pasta de auditoria na sua Home se ela não existir
mkdir -p $HOME/auditoria_urgente

# 2. Salva quem rodou o script e o horário exato em um arquivo de log
echo "Investigação iniciada por: $USER" > $HOME/auditoria_urgente/log.txt
echo "Horário do scan: $(date)" >> $HOME/auditoria_urgente/log.txt

# 3. Lista todas as conexões de rede ativas no momento e joga no relatório
echo "--- CONEXÕES DE REDE ATIVAS ---" >> $HOME/auditoria_urgente/log.txt
ss -tulpn | grep ":22" >> $HOME/auditoria_urgente/log.txt

echo "Relatório gerado com sucesso em $HOME/auditoria_urgente/log.txt"
