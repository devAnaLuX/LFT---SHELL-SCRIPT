#!/bin/bash

Nomes=()
Medias=()

calculo_media(){
    nota1=$1
    nota2=$2
    media=$(echo "scale=2; ($nota1 + $nota2)/2" | bc)
}

contador=0
continuar="s"

while [ "$continuar" = "s" ] || [ "$continuar" = "S" ]
do
    echo -n "Digite o nome do aluno: "
    read nome
 
    echo -n "Digite a nota 1: "
    read nota1
 
    echo -n "Digite a nota 2: "
    read nota2
    
    media=$(calculo_media "$nota1" "$nota2")
    
    Nomes[indice]=$nome
    Medias[indice]=$media
    
    indice=$((indice + 1))
    
    echo ""
    echo -n "Deseja cadastrar outro aluno? [s/n]: "
    read continuar
done

total=${#nomes[@]}
 
for ((i = 0; i < total; i++))
do
    nome_aluno=${nomes[i]}
    media_aluno=${medias[i]}
 
    aprovado=$(echo "$media_aluno >= 6.0" | bc)
 
    if [ "$aprovado" -eq 1 ]
    then
        situacao="Aprovado"
    else
        situacao="Reprovado"
    fi
 
    echo "Nome: $nome_aluno | Média: $media_aluno | Situação: $situacao"
done