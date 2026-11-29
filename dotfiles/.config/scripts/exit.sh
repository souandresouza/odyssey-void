#!/usr/bin/env bash
# Menu de saída/bloqueio. Funciona em mangowm (e em Sway, como fallback).

set -euo pipefail

lock_cmd="$HOME/.config/scripts/lock.sh"

# Opções do fuzzel (versão >= 1.11)
conf=(--dmenu --match-mode=exact "--launch-prefix=<not set>")
options=("🔒\tBloquear\n" "🔄\tReiniciar\n" "⏻\tDesligar")

sel_option=$(echo -e "${options[@]}" | fuzzel "${conf[@]}" --lines=5 --prompt "Seleciona uma opção:  ")

if [[ -n ${sel_option:-} ]]; then
    action=$(echo "$sel_option" | awk '{print $NF}')

    confirm=$(echo -e "Não - cancelar\nSim - confirmar" | \
        fuzzel "${conf[@]}" --lines=2 --prompt "Confirmar $action ?  " | awk '{print $1}')

    if [[ ${confirm:-} == "Sim" ]]; then
        case $action in
            "Bloquear")
                "$lock_cmd"
                ;;
            "Reiniciar")
                loginctl reboot
                ;;
            "Desligar")
                loginctl poweroff
                ;;
        esac
    fi
fi

exit 0
