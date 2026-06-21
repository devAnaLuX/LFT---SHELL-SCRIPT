#!/bin/bash

DIR=~/LFT/Ex1Script

if [ -d "$DIR" ]
then
    echo "Diretório já existe"
    exit 
else
    
    echo "O diretório $DIR não existe. Deseja criá-lo? [s/n]"
    read RESPOSTA 

    if [ "$RESPOSTA" = "n" ]
    then
        exit 
    else
        mkdir -p "$DIR"
        echo "Diretório criado com sucesso."
    fi
fi