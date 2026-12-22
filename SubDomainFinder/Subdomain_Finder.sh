#!/bin/bash

# Usage: ./Subdomain_Finder.sh domain.com [output_file]
# Default output: subs_<domain>.txt

# Subfinder is required
domain="$1"
if [ -z "$domain" ]; then
    echo "Usage: $0 <domain> [output_file]"
    exit 1
fi

if ! command -v subfinder >/dev/null 2>&1; then
    echo "[!] subfinder not found. Install it from ProjectDiscovery first."
    exit 1
fi

output="${2:-subs_$domain.txt}"

subfinder -d "$domain" -silent | sort -u > "$output"
echo "[*] $(wc -l < "$output") subdomains saved to $output"
