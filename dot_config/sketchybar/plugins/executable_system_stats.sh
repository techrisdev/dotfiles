#!/bin/bash

CPU="${CPU_USAGE:-—}"
RAM="${RAM_USAGE:-—}"
CPU_TEMP="${CPU_TEMP:-—}"

sketchybar --set cpu label="$CPU" \
           --set ram label="$RAM" \
           --set cpu_temp label="$CPU_TEMP"

sketchybar --set cpu icon.padding_right=5 label.padding_right=8 \
           --set ram icon.padding_right=5 label.padding_right=8 \
           --set cpu_temp icon.padding_right=5 label.padding_right=8 \
