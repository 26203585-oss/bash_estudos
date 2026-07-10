#!/bin/bash
echo "O espaço em disco é:"
df -h | grep "/dev/sdd"
echo "...Iniciando limpeza..."
sudo apt autoremove -y
sudo apt clean
echo "O espaço agora é:"
df -h | grep "/dev/sdd"
