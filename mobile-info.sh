#!/bin/bash

# Colors
CYAN="\033[36m"
GREEN="\033[32m"
YELLOW="\033[33m"
MAGENTA="\033[35m"
RESET="\033[0m"

# Terminal width
cols=$(tput cols)

# Function to print a wrapped table row
print_row() {
    local key="$1"
    local value="$2"
    local key_width=20
    local value_width=$((cols - key_width - 5))
    
    # Wrap value if too long
    wrapped_value=$(echo "$value" | fold -s -w $value_width)
    first_line=true
    while IFS= read -r line; do
        if $first_line; then
            printf "${CYAN}│ ${YELLOW}%-${key_width}s${RESET} ${GREEN}%-${value_width}s${CYAN} │${RESET}\n" "$key" "$line"
            first_line=false
        else
            printf "${CYAN}│ ${YELLOW}%-${key_width}s${RESET} ${GREEN}%-${value_width}s${CYAN} │${RESET}\n" "" "$line"
        fi
    done <<< "$wrapped_value"
}

# Draw table border
draw_border() {
    printf "${CYAN}╔"
    for ((i=0;i<cols-2;i++)); do printf "═"; done
    printf "╗${RESET}\n"
}

draw_mid() {
    printf "${CYAN}╠"
    for ((i=0;i<cols-2;i++)); do printf "═"; done
    printf "╣${RESET}\n"
}

draw_bottom() {
    printf "${CYAN}╚"
    for ((i=0;i<cols-2;i++)); do printf "═"; done
    printf "╝${RESET}\n"
}

# Print Title
draw_border
title="🚀 Mobile + Termux Info 🚀"
printf "${CYAN}│${MAGENTA}%*s${CYAN}│${RESET}\n" $(( (cols + ${#title}) / 2 )) "$title"
draw_mid

# Device Information
print_row "Manufacturer" "$(getprop ro.product.manufacturer)"
print_row "Model" "$(getprop ro.product.model)"
print_row "Android Ver" "$(getprop ro.build.version.release)"
print_row "Kernel" "$(uname -r)"
print_row "Architecture" "$(uname -m)"
print_row "Supported ABIs" "$(getprop ro.product.cpu.abilist)"
draw_mid

# Termux Information
print_row "Termux Ver" "$TERMUX_VERSION"
print_row "Home Dir" "$TERMUX__HOME"
print_row "Prefix" "$TERMUX__PREFIX"
plugins=$(ls $TERMUX__PREFIX/libexec/termux-* | xargs -n1 basename | paste -sd ", " -)
print_row "Installed Plugins" "$plugins"
draw_mid

# Environment Details
print_row "User ID" "$TERMUX__UID"
print_row "Target SDK" "$TERMUX_APP__TARGET_SDK"
print_row "LD_PRELOAD" "$LD_PRELOAD"
repos=$(grep ^deb $PREFIX/etc/apt/sources.list)
print_row "Repositories" "$repos"

draw_bottom
