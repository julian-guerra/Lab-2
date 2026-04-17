#!/bin/bash

echo "ingrese su edad"
read edad

id [ $edad -ge 20 ]
then
echo "es mayor de 20"
fi

if [ $edad -lt 20 ]
then
echo "es menor de 20"
fi



