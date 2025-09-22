# ~/.bashrc

# स्क्रीन क्लियर करें
clear

# Access Granted text
echo "Access Granted..." | lolcat
echo

# Multi-line ASCII banner
banner=$(cat <<'EOF'
 ██████╗  █████╗ ██╗   ██╗██████╗ ██╗
██╔════╝ ██╔══██╗██║   ██║██╔══██╗██║
██║  ███╗███████║██║   ██║██████╔╝██║
██║   ██║██╔══██║██║   ██║██╔══██╗██║
╚██████╔╝██║  ██║╚██████╔╝██║  ██║██║
 ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝
EOF
)

# Banner को center में print करना
while IFS= read -r line; do
    cols=$(tput cols)
    padding=$(( (cols - ${#line}) / 2 ))
    printf "%*s%s\n" $padding "" "$line"
done <<< "$banner" | lolcat

# Signature + Welcome text
sig="▂▃▄▅▆▇▓▒░ Coded By KGSHANKAR ░▒▓▇▆▅▄▃▂"
welcome="🚀 Welcome, KGSHANKAR! 👾"

# सबसे लंबी लाइन की length
max_width=${#sig}
[ ${#welcome} -gt $max_width ] && max_width=${#welcome}

# बॉर्डर लाइन
border=$(printf '═%.0s' $(seq 1 $((max_width + 4))))

# Center करने के लिए padding calc
pad_sig=$(( (max_width - ${#sig}) / 2 ))
pad_wel=$(( (max_width - ${#welcome}) / 2 ))

# Neon box बनाना (padding lines ↑↓)
box="╔$border╗
║$(printf ' %.0s' $(seq 1 $((max_width + 2))))║
║$(printf ' %.0s' $(seq 1 $pad_sig))$sig$(printf ' %.0s' $(seq 1 $((max_width - pad_sig - ${#sig}))))║
║$(printf ' %.0s' $(seq 1 $pad_wel))$welcome$(printf ' %.0s' $(seq 1 $((max_width - pad_wel - ${#welcome}))))║
║$(printf ' %.0s' $(seq 1 $((max_width + 2))))║
╚$border╝"

# Center + lolcat print
while IFS= read -r line; do
    cols=$(tput cols)
    padding=$(( (cols - ${#line}) / 2 ))
    if [[ "$line" == ║*║ ]]; then
        printf "%*s%s\n" $padding "" "$line" | lolcat
    else
        printf "%*s\033[36m%s\033[0m\n" $padding "" "$line"
    fi
done <<< "$box"


 #Multi-line ASCII banner link
#https://patorjk.com/software/taag/#p=display&f=Graffiti&t=Type%20Something>
#exec fish

# Auto start Fish shell (only if not already in Fish)
if [ -z "$FISH_VERSION" ]; then
    exec fish
fi
