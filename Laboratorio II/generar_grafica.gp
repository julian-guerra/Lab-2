set terminal png size 800, 600
set output 'grafica_proceso.png'
set title "Consumo de CPU y Memoria del Proceso"
set xlabel "Tiempo (Segundos Unix)"
set ylabel "Porcentaje (%)"
set grid
plot "evolucion_proceso.dat" using 1:2 with lines title "CPU", \
"evolucion_proceso.dat" using 1:3 with lines title "Memoria"

