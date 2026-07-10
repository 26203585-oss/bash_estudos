#!/bin/bash
echo "Digite o IP que deseja testar:"
read alvo
ping -c 1 $alvo
if [ $? -eq 0 ]; then
    echo "O host está UP ou vivo!"
else
    echo "O host esta DOWN ou inacessivel!"
fi
