#!/bin/bash
file=targets.txt

if [ ! -f "$file" ]; then
	echo "[!] $file not found. Put one target per line in $file and re-run."
	exit 1
fi

if ! command -v nmap >/dev/null 2>&1; then
	echo "[!] nmap is not installed."
	exit 1
fi

mkdir -p logs

while IFS= read -r target || [ -n "$target" ]; do

	# Strip Windows CR and surrounding whitespace; skip blank lines and #comments.
	target="${target//$'\r'/}"
	target="${target#"${target%%[![:space:]]*}"}"
	target="${target%"${target##*[![:space:]]}"}"
	[ -z "$target" ] && continue
	case "$target" in \#*) continue ;; esac

	# Targets like 10.0.0.0/24 contain '/', which would break the log path.
	logname="${target//\//_}"

	echo "[*] Scanning $target -> logs/${logname}.log"

	# </dev/null: keep nmap from reading the rest of targets.txt off stdin.
	nmap -Pn "$target" -sV \
	--script "http-headers,http-enum,ssl-cert,ssl-enum-ciphers" \
	--script-args "http.useragent=Mozilla/5.0,test" \
	-T3 --max-rate 50 --max-retries 2 \
	-oN "logs/${logname}.log" </dev/null

done < "$file"
