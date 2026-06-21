#!/bin/bash
echo -n "Digite nota 1: "
read nota1
echo -n "Digite nota 2: "
read nota2
MEDIA=$(((nota1+nota2)/2))
if [ "$MEDIA" -gt 6 ]
then
    echo "Aprovado!"
else
    echo "Reprovado!"
fi

#Não funciona no online GDB, foi executado na maquina virtual ubuntu