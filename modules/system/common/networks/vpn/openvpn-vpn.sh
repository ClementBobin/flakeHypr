#!/usr/bin/env bash

# OpenVPN Manager
# Mirrors wireguard-vpn and openfortivpn script structure

CONFIG_DIR="$HOME/vpn"
CONFIG_FILE="$CONFIG_DIR/vpn-config.ovpn"
NIX_PACKAGE="openvpn"
PID_FILE="/tmp/openvpn.pid"
LOG_FILE="/tmp/openvpn.log"

# Colors for TUI
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

print_header() {
    echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║${NC}       ${GREEN}OpenVPN Manager${NC}                  ${BLUE}║${NC}"
    echo -e "${BLUE}╚════════════════════════════════════════╝${NC}"
    echo ""
}

print_status() {
    echo -e "${CYAN}Current VPN status:${NC}"
    if [[ -f "$PID_FILE" ]]; then
        local pid
        pid=$(cat "$PID_FILE")
        if kill -0 "$pid" 2>/dev/null; then
            echo -e "  ${GREEN}● Active${NC} (PID: $pid)"
        else
            echo -e "  ${RED}● Not running${NC} (stale PID file)"
            rm -f "$PID_FILE"
        fi
    else
        echo -e "  ${RED}● Not connected${NC}"
    fi
    echo ""
}

select_with_arrows() {
    local title="$1"
    shift
    local options=("$@")
    local selected=0
    local key

    tput civis  # hide cursor
    clear

    while true; do
        tput cup 0 0
        tput ed

        print_header
        print_status

        echo -e "${YELLOW}${title}${NC}"
        echo ""

        for i in "${!options[@]}"; do
            if [[ $i -eq $selected ]]; then
                echo -e "  ${GREEN}› ${options[$i]}${NC}"
            else
                echo -e "    ${options[$i]}"
            fi
        done

        echo ""
        echo -e "${CYAN}Use ↑/↓ arrows to navigate, Enter to select, q to quit${NC}"

        read -rsn1 key
        if [[ $key == $'\x1b' ]]; then
            read -rsn2 key
            case $key in
                '[A')  # up
                    (( selected-- ))
                    [[ $selected -lt 0 ]] && selected=$(( ${#options[@]} - 1 ))
                    ;;
                '[B')  # down
                    (( selected++ ))
                    [[ $selected -ge ${#options[@]} ]] && selected=0
                    ;;
            esac
        elif [[ $key == "" ]]; then  # Enter
            tput cnorm
            return $selected
        elif [[ $key == "q" ]] || [[ $key == "Q" ]]; then
            tput cnorm
            return 255
        fi
    done
}

# ─── Actions ────────────────────────────────────────────────────────────────

do_status() {
    clear
    print_header
    echo -e "${CYAN}OpenVPN Status:${NC}"
    echo ""

    if [[ -f "$PID_FILE" ]]; then
        local pid
        pid=$(cat "$PID_FILE")
        if kill -0 "$pid" 2>/dev/null; then
            echo -e "  ${GREEN}● Connected${NC}"
            echo -e "  PID: $pid"
            echo ""
            echo -e "${CYAN}Process info:${NC}"
            ps -p "$pid" -o pid,etime,cmd 2>/dev/null || true
        else
            echo -e "  ${RED}● Not running${NC} (stale PID file)"
            rm -f "$PID_FILE"
        fi
    else
        echo -e "  ${RED}● Not connected${NC}"
    fi

    echo ""

    if [[ -f "$LOG_FILE" ]]; then
        echo -e "${CYAN}Recent log (last 10 lines):${NC}"
        tail -10 "$LOG_FILE"
    fi

    echo ""
    echo -e "${CYAN}Press Enter to continue...${NC}"
    read
}

do_up() {
    local configs=()
    if [[ -d "$CONFIG_DIR" ]]; then
        while IFS= read -r file; do
            configs+=("$(basename "$file")")
        done < <(find "$CONFIG_DIR" -maxdepth 1 \( -name "*.ovpn" -o -name "openvpn*.conf" \) -type f | sort)
    fi

    if [[ ${#configs[@]} -eq 0 && -f "$CONFIG_FILE" ]]; then
        configs+=("$(basename "$CONFIG_FILE")")
    fi

    if [[ ${#configs[@]} -eq 0 ]]; then
        clear
        print_header
        echo -e "${RED}No OpenVPN configs found in $CONFIG_DIR${NC}"
        echo -e "Expected files matching: *.ovpn or openvpn*.conf"
        echo ""
        echo -e "${CYAN}Press Enter to continue...${NC}"
        read
        return
    fi

    local chosen_config
    if [[ ${#configs[@]} -eq 1 ]]; then
        chosen_config="${configs[0]}"
    else
        select_with_arrows "Select OpenVPN config to start:" "${configs[@]}"
        local result=$?
        if [[ $result -eq 255 ]] || [[ $result -lt 0 ]] || [[ $result -ge ${#configs[@]} ]]; then
            return
        fi
        chosen_config="${configs[$result]}"
    fi

    clear
    print_header
    echo -e "${YELLOW}Starting VPN with: ${chosen_config}${NC}"
    echo ""

    if [[ -f "$PID_FILE" ]]; then
        local pid
        pid=$(cat "$PID_FILE")
        if kill -0 "$pid" 2>/dev/null; then
            echo -e "${RED}VPN is already running (PID: $pid)${NC}"
            echo -e "${CYAN}Press Enter to continue...${NC}"
            read
            return
        fi
        rm -f "$PID_FILE"
    fi

    echo -e "${CYAN}Sudo password required to launch OpenVPN:${NC}"
    read -rsp "  [sudo] password for $USER: " sudo_pass
    echo ""

    if ! echo "$sudo_pass" | sudo -S true 2>/dev/null; then
        echo -e "${RED}✗ Incorrect sudo password.${NC}"
        echo ""; echo -e "${CYAN}Press Enter to continue...${NC}"; read; return
    fi

    echo -e "${CYAN}Connecting... (output below)${NC}"; echo ""

    local cmd=(openvpn --config "$CONFIG_DIR/$chosen_config")

    nix-shell -p "$NIX_PACKAGE" --run "
        setsid bash -c '
            echo \$\$ > \"$PID_FILE\"
            exec echo \"$sudo_pass\" | sudo -S ${cmd[*]}
        ' > \"$LOG_FILE\" 2>&1 &
    "

    echo -e "${CYAN}── log ─────────────────────────────────────${NC}"
    sleep 1
    tail -f "$LOG_FILE" &
    local tail_pid=$!
    sleep 5
    kill "$tail_pid" 2>/dev/null
    wait "$tail_pid" 2>/dev/null
    echo -e "${CYAN}────────────────────────────────────────────${NC}"; echo ""

    if [[ -f "$PID_FILE" ]] && [[ -s "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
        echo -e "${GREEN}✓ VPN connected (PID: $(cat "$PID_FILE"))${NC}"
    else
        echo -e "${RED}✗ VPN failed to connect — full log: $LOG_FILE${NC}"
        tail -5 "$LOG_FILE" 2>/dev/null || true
    fi

    echo ""; echo -e "${CYAN}Press Enter to continue...${NC}"; read
}

do_down() {
    clear
    print_header

    if [[ ! -f "$PID_FILE" ]]; then
        echo -e "${RED}No active OpenVPN session found.${NC}"
        echo ""
        echo -e "${CYAN}Press Enter to continue...${NC}"
        read
        return
    fi

    local pid
    pid=$(cat "$PID_FILE")

    if ! kill -0 "$pid" 2>/dev/null; then
        echo -e "${RED}VPN is not running (stale PID file removed).${NC}"
        rm -f "$PID_FILE"
        echo ""
        echo -e "${CYAN}Press Enter to continue...${NC}"
        read
        return
    fi

    echo -e "${YELLOW}Stopping VPN (PID: $pid)...${NC}"
    sudo kill "$pid" 2>/dev/null || true
    sleep 1

    if kill -0 "$pid" 2>/dev/null; then
        sudo kill -9 "$pid" 2>/dev/null || true
    fi

    rm -f "$PID_FILE"
    echo -e "${GREEN}✓ VPN stopped${NC}"
    sleep 2
}

do_config() {
    clear
    print_header
    echo -e "${CYAN}OpenVPN Configuration:${NC}"
    echo ""

    if [[ ! -f "$CONFIG_FILE" ]]; then
        echo -e "${RED}No config file found at: $CONFIG_FILE${NC}"
    else
        echo -e "${CYAN}Config file: ${YELLOW}$CONFIG_FILE${NC}"
        echo ""
        while IFS= read -r line; do
            if echo "$line" | grep -qiE "^\s*(secret|ca|cert|key)\s+"; then
                echo -e "$line ${RED}[inline/path]${NC}"
            else
                echo "$line"
            fi
        done < "$CONFIG_FILE"
    fi

    echo ""
    echo -e "${CYAN}Press Enter to continue...${NC}"
    read
}

do_edit() {
    local files=()

    if [[ -d "$CONFIG_DIR" ]]; then
        while IFS= read -r file; do
            files+=("$file")
        done < <(find "$CONFIG_DIR" -maxdepth 1 \( -name "*.ovpn" -o -name "openvpn*.conf" \) -type f | sort)
    fi

    if [[ ${#files[@]} -eq 0 ]]; then
        clear
        print_header
        echo -e "${YELLOW}No config files found. Create default config at $CONFIG_FILE? [y/N]${NC}"
        read -r answer
        if [[ "$answer" =~ ^[Yy]$ ]]; then
            mkdir -p "$CONFIG_DIR"
            cat > "$CONFIG_FILE" <<'EOF'
client
dev tun
proto udp
remote vpn.example.com 1194
resolv-retry infinite
nobind
persist-key
persist-tun
remote-cert-tls server
cipher AES-256-GCM
auth SHA256
verb 3
<ca>
-----BEGIN CERTIFICATE-----
...
-----END CERTIFICATE-----
</ca>
EOF
            echo -e "${GREEN}✓ Created $CONFIG_FILE${NC}"
            sleep 1
            ${EDITOR:-nano} "$CONFIG_FILE"
        fi
        return
    fi

    local file_names=()
    for f in "${files[@]}"; do
        file_names+=("$(basename "$f")")
    done
    file_names+=("[ Open config directory ]")

    select_with_arrows "Select file to edit:" "${file_names[@]}"
    local result=$?

    if [[ $result -eq 255 ]]; then
        return
    fi

    if [[ $result -eq ${#files[@]} ]]; then
        clear
        print_header
        echo -e "${CYAN}Opening config directory: $CONFIG_DIR${NC}"
        echo ""
        ls -la "$CONFIG_DIR"
        echo ""
        echo -e "${YELLOW}Opening in file manager...${NC}"
        if command -v xdg-open &>/dev/null; then
            xdg-open "$CONFIG_DIR" &
        elif command -v nautilus &>/dev/null; then
            nautilus "$CONFIG_DIR" &
        elif command -v dolphin &>/dev/null; then
            dolphin "$CONFIG_DIR" &
        else
            echo -e "${RED}No file manager found. Directory: $CONFIG_DIR${NC}"
        fi
        sleep 2
        return
    fi

    clear
    print_header
    echo -e "${CYAN}Editing: ${files[$result]}${NC}"
    echo ""
    ${EDITOR:-nano} "${files[$result]}"
}

main_menu() {
    local options=(
        "Start VPN (up)"
        "Stop VPN (down)"
        "Show Status"
        "Show Config"
        "Edit Config"
        "Exit"
    )

    while true; do
        select_with_arrows "OpenVPN Manager - Main Menu" "${options[@]}"
        local choice=$?

        case $choice in
            0) do_up ;;
            1) do_down ;;
            2) do_status ;;
            3) do_config ;;
            4) do_edit ;;
            5|255)
                clear
                exit 0
                ;;
        esac
    done
}

case "${1:-}" in
    up)     do_up ;;
    down)   do_down ;;
    status) do_status ;;
    config) do_config ;;
    edit)   do_edit ;;
    menu|"") main_menu ;;
    *)
        echo "Usage: openvpn-vpn [up|down|status|config|edit|menu]"
        exit 1
        ;;
esac