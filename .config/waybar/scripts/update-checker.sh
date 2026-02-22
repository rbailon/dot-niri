#!/bin/bash

# Cuenta del numero de procesos del script iniciados
scr_name=$(basename "$0")
procs_count=$(ps aux | grep -F "$scr_name" | grep -v grep | grep -v $$ | wc -l)

# Si hay más de una esperamos
if [ $procs_count -gt 1 ]; then
    sleep $procs_count
fi

# Cuenta actualizaciones oficiales
official=$(checkupdates 2>/dev/null | wc -l)

# Cuenta actualizaciones de AUR (opcional)
aur=$(paru -Qua 2>/dev/null | wc -l)

# Suma total
total=$((official + aur))

# Salida formateada
if [[ "$total" -eq 0 ]]; then
    # echo " ✓"
	echo "<span foreground='#5aab3f'>✓</span>"
elif [[ "$total" -gt 100 ]]; then
    # echo " $total"
	echo "<span foreground='#ba4a61'>$total</span>"
elif [[ "$total" -gt 20 ]]; then
    # echo " $total"
	echo "<span foreground='#b86633'>$total</span>"
else
    # echo "$total"
	echo "$total"
fi

