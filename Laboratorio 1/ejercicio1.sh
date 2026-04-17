#!/bin/bash

if [ "$EUID" -ne 0 ]; then
echo "ERROR: Debe ejecutar el script como root" 
exit 1
fi


if [ "$#" -ne 3]; then
echo "Uso: $0 <usuario> <grupo> <archivo>"
exit 1
fi

USUARIO=$1
GRUPO=$2
ARCHIVO=$3


if [ ! -f "$ARCHIVO" ]; then
echo "ERROR: El archivo $ARCHIVO no existe"
exit 1
fi


if getent group "$GRUPO" > /dev/null; then
echo "El grupo $GRUPO ya existe"
else
groupadd "$GRUPO"
echo "Grupo $GRUPO creado"
fi


if id "$USUARIO" > /dev/null 2>&1; then
usermod -aG "$GROUP" "$USUARIO"
echo "Usuario $USUARIO ya existe; agregado al grupo $GRUPO"
else
useradd -G "$GRUPO" "$USUARIO"
echo "Usuario $USUARIO creado"
fi


chown "$USUARIO:$GRUPO" "$ARCHIVO"
chmod 740 "$ARCHIVO"

echo "Archivo $ARCHIVO asignado a $USUARIO:$GRUPO con permisos 740" [
