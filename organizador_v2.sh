#!/bin/bash
# TESTE: A gaveta $1 está vazia? (-z significa "zero/vazio")
if [ -z "$1" ]; then
	echo "ERRO: VocÊ esqueceu de digitar o nome do estudante!"
	echo "Uso correto: ./organizador_v2.sh NomeDoEstudante TipoDeTreino"
	exit
fi
mkdir -p "$1/$2"
echo "Estrutura para $1 criada"
