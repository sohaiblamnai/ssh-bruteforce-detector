# ssh-bruteforce-detector
Real-time SSH log monitoring tool with automated UFW blocking and Discord incident alerting.
# SSH Bruteforce IDPS

A simple and lightweight Bash script that protects your Linux server against SSH brute-force attacks. 

![Architecture](./idps.png)

## How it works

1. **Monitors** `/var/log/auth.log` in real-time.
2. **Detects** if an IP address fails to log in 4 times.
3. **Blocks** the attacker automatically using `ufw` (Insert rule 1).
4. **Alerts** the admin via a Discord Webhook.

## Setup & Usage

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/sohaiblamnai/ssh-bruteforce-detector.git](https://github.com/sohaiblamnai/ssh-bruteforce-detector.git)
   cd ssh-bruteforce-detector
2. **Add your Webhook:**
   Open `idps.sh` and replace the Webhook URL variable with your own Discord URL.

3. **Make it executable & Run (Requires root):**
   ```bash
   chmod +x idps.sh
   sudo ./idps.sh
