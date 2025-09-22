#!/usr/bin/env bash


# ================================
# Subdomain Finder Script (.sh)
# ================================
# Usage: ./subdomains.sh example.com

# ----------[ Colors ]----------
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# ----------[ Check Input ]----------
if [ -z "$1" ]; then
    echo -e "${RED}[!] Usage: $0 <domain.com>${NC}"
    exit 1
fi

DOMAIN=$1
OUTPUT_FILE="subdomains_$DOMAIN.txt"
ALIVE_FILE="alive_subdomains_$DOMAIN.txt"

echo -e "${GREEN}[*] Finding subdomains for: $DOMAIN${NC}"

# ----------[ Fetch from crt.sh ]----------
echo -e "${GREEN}[+] Querying crt.sh...${NC}"
curl -s "https://crt.sh/?q=%25.$DOMAIN&output=json" | \
    jq -r '.[].name_value' | \
    sed 's/\*\.//g' | \
    sort -u > "$OUTPUT_FILE"

COUNT=$(wc -l < "$OUTPUT_FILE")
echo -e "${GREEN}[+] Found $COUNT unique subdomains.${NC}"
echo

# ----------[ Show Subdomains ]----------
cat "$OUTPUT_FILE"

# ----------[ Optional: Check if alive ]----------
echo
read -p "[?] Do you want to check which subdomains are alive? (y/n): " check_alive

if [[ "$check_alive" == "y" || "$check_alive" == "Y" ]]; then
    echo -e "${GREEN}[*] Checking for alive subdomains (HTTP)...${NC}"
    > "$ALIVE_FILE"
    while read sub; do
        if curl -s --head --connect-timeout 3 "http://$sub" | grep -q "200\|301\|302"; then
            echo -e "${GREEN}[ALIVE] $sub${NC}"
            echo "$sub" >> "$ALIVE_FILE"
        else
            echo -e "${RED}[DEAD]  $sub${NC}"
        fi
    done < "$OUTPUT_FILE"

    ALIVE_COUNT=$(wc -l < "$ALIVE_FILE")
    echo
    echo -e "${GREEN}[+] $ALIVE_COUNT subdomains are alive. Saved to $ALIVE_FILE${NC}"
else
    echo -e "${GREEN}[+] Skipping alive check.${NC}"
fi

echo -e "${GREEN}[✓] Done.${NC}"
