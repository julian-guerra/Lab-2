#!/bin/bash

if [ -z "$1" ]; then
echo "Uso: $0 <nombre del proceso>"
exit 1
fi

PROCESO=$1
LOG_FILE="log_$PROCESO.txt"

echo "monitoreando el proceso> $PROCESO"
echo "registrando de metricas para $PROCESO" > $LOG_FILE
echo "--------------------------------" >> $LOG_FILE

while true; do
PID=$(pgrep -x "PROCESO")
CPU_VAL=$(ps -p $PID -o %cpu= | tr -d ' ')
MEM_VAL=$(ps -p $PID -o %mem= | tr -d ' ')

echo "$(date +%s) $CPU_VAL $MEM_VAL" >> evolucion_proceso.dat

if [ -z "$PID" ]; then
echo "Error> el proceso '$PROCESO' no esta en ejecucion."
else
CPU=$(ps -p $PID -o %cpu=)
MEM=$ (ps -p $PID -o %mem=)
ESTADO=$(grep "State:" /proc/$PID/status | awk '{print $2, $3}')
HORA=$(date "+%Y-%m-%d %H:%M:%S)
echo "[$Hora] CPU: $CPU% | MEM: $MEM% | Estado: $ESTADO" >> %LOG_FILE
fi

sleep 5

done
