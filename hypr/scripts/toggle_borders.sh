#!/bin/bash
current_border=$(hyprctl getoption general:border_size | grep int | awk '{print $2}')
if [ $current_border -eq 0 ]; then
    hyprctl --batch "keyword general:border_size 2 ; keyword decoration:rounding 10"
else
    hyprctl --batch "keyword general:border_size 0 ; keyword decoration:rounding 0"
fi
