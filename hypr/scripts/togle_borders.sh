#!/bin/bash

# Obtener el tamaño actual del borde
current_border=$(hyprctl getoption general:border_size | grep int | awk '{print $2}')

# Obtener el redondeo actual
current_rounding=$(hyprctl getoption decoration:rounding | grep int | awk '{print $2}')

# Valores normales (ajusta estos números a tus preferencias)
NORMAL_BORDER=2
NORMAL_ROUNDING=10

# Verificar el estado actual y alternar
if [ $current_border -eq 0 ]; then
    # Restaurar bordes normales
    hyprctl --batch "keyword general:border_size $NORMAL_BORDER ; keyword decoration:rounding $NORMAL_ROUNDING"
    notify-send "Bordes ACTIVADOS" "Tamaño: $NORMAL_BORDER px, Redondeo: $NORMAL_ROUNDING px" -a "Hyprland"
else
    # Quitar bordes completamente
    hyprctl --batch "keyword general:border_size 0 ; keyword decoration:rounding 0"
    notify-send "Bordes DESACTIVADOS" "" -a "Hyprland"
fi
