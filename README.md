# 🔍 Subdomain Finder (Bash Script)

A lightweight, terminal-based subdomain discovery tool written in Bash. It uses [crt.sh](https://crt.sh) — a public Certificate Transparency log search engine — to enumerate subdomains for any given domain, and optionally checks which of them are alive via HTTP.

---

## 📌 Table of Contents

- [Features](#features)
- [Demo](#demo)
- [Installation](#installation)
- [Usage](#usage)
- [Requirements](#requirements)
- [How It Works](#how-it-works)
- [Output Files](#output-files)
- [Limitations](#limitations)
- [License](#license)
- [Author](#author)

---

## ✨ Features

- 🔎 Fetches subdomains from `crt.sh` using their JSON endpoint
- 🧹 Filters wildcards and duplicates
- 📄 Saves subdomains to a structured output file
- 🌐 Optionally checks for HTTP/HTTPS availability (alive subdomains)
- ✅ Compatible with most modern Linux distributions
- 🎨 Color-coded output for better terminal readability
- 💡 No API keys or authentication needed

---

## 📽️ Demo

![demo](https://user-images.githubusercontent.com/your-username/demo.gif)  
*A quick demo of how the script works in a Linux terminal.*

---

## ⚙️ Installation

1. **Clone the repository** (or download the script directly):

```bash
git clone https://github.com/your-username/subdomain-finder.git
cd subdomain-finder

    Make the script executable:

chmod +x subdomains.sh

    (Optional) Move it to your $PATH:

sudo mv subdomains.sh /usr/local/bin/subfinder

Now you can run it globally as subfinder.
🚀 Usage

Basic syntax:

./subdomains.sh <domain.com>

Example:

./subdomains.sh example.com

    After fetching subdomains, the script will prompt:

    Do you want to check which subdomains are alive? (y/n):

If you select y, it will check each subdomain via HTTP (port 80) to determine if it's alive.
✅ Example Output

[*] Finding subdomains for: example.com
[+] Querying crt.sh...
[+] Found 15 unique subdomains.

sub1.example.com
admin.example.com
shop.example.com

[?] Do you want to check which subdomains are alive? (y/n): y
[*] Checking for alive subdomains (HTTP)...

[ALIVE] sub1.example.com
[DEAD]  admin.example.com
[ALIVE] shop.example.com

[+] 2 subdomains are alive. Saved to alive_subdomains_example.com.txt
[✓] Done.

📂 Output Files

Two files are generated:
File Name	Description
subdomains_<domain>.txt	All discovered subdomains
alive_subdomains_<domain>.txt	Only live (HTTP-responding) subdomains

Example:

subdomains_example.com.txt
alive_subdomains_example.com.txt

🧰 Requirements

Make sure the following tools are installed:
Tool	Purpose
bash	Required shell interpreter
curl	Makes HTTP requests
jq	Parses JSON output from crt.sh
sed	Removes wildcard entries
sort	Deduplicates results
grep	Filters HTTP status codes
📦 Install dependencies (Debian/Ubuntu):

sudo apt update && sudo apt install curl jq sed coreutils grep -y

⚙️ How It Works

    Query crt.sh:
    The script sends a GET request to:
    https://crt.sh/?q=%25.<domain>&output=json

    Parse JSON Output with jq:
    It extracts all domain names from the name_value field.

    Sanitize & Deduplicate:
    Removes wildcard entries like *.example.com and sorts them.

    Optional Liveness Check:
    Uses curl to test HTTP connectivity for each subdomain.

⚠️ Limitations

    Only queries Certificate Transparency logs from crt.sh

    Some subdomains may not resolve or be outdated

    Only checks HTTP (port 80) by default — no HTTPS or custom ports

    No DNS resolution or advanced validation

🛡️ License

This project is licensed under the MIT License

.
👤 Author

Your Name
GitHub: @your-username

Twitter/X: @yourhandle

Email: you@example.com
⭐️ Show Your Support

If you found this project useful:

    Give it a ⭐️ on GitHub

    Share it with your friends

    Fork and improve it!
