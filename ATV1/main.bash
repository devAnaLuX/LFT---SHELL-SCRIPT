#!/bin/bash

echo -n "Digite o numero 1 = "
read num1

echo -n "Digite o numero 2 = "
read num2

if [ "$num1" -eq "$num2" ]
then
    
    echo "Os números são iguais."
elif [ "$num1" -gt "$num2" ]
then
    
    echo "$num1 é maior que $num2"
else
    
    echo "$num1 é menor que $num2"
fi