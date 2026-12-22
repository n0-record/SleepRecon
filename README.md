# Sleeping Scan

1. This tool runs in the background while you are doing something else or sleeping.
2. It can be used in the bug bounty programs
3. It has security measures which slows down the scan to comply with bug bounty programs.

## How to use

1. Generate the list of subdomains and store them in a file named `targets.txt` (one per line; blank lines and `#comments` are skipped).
    - You can use the [SubDomainFinder](SubDomainFinder) script I created (it requires the `subfinder` tool): `./Subdomain_Finder.sh example.com targets.txt`
2. Run the `SleepingScan.sh` file from the folder that holds `targets.txt`.
3. Wait and all your scans will be in the logs folder.
