#!/bin/bash

echo "Qual é a sua idade?"
read idade

if [ $idade -ge 18 ]; then
    echo "Você é maior de idade."
else
    echo "Você é menor de idade."
fi

# Comparação numérica
# -eq → igual
# -ne → diferente
# -gt → maior que
# -ge → maior ou igual
# -lt → menor que
# -le → menor ou igual
