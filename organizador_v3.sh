#!/bin/bash
# TESTE: A gaveta $1 está vazia? (-z significa "zero/vazio")
if [ "$#" -lt 2 ]; then
	echo "ERRO: Faltam informações! Preciso do estudante e do treino."
	exit
fi
mkdir -p "$1/$2"
echo "Estrutura para $1 criada"
