#!/bin/bash

logs='/var/log/auth.log'
count=0
last_ip=""

url="YOUR_DISCORD_WEBHOOK_URL_HERE"

tail -F /var/log/auth.log | while read -r ligne; do
    if echo "$ligne" | grep -q "Failed password"; then
        ip=$(echo "$ligne" | grep -oP 'from \K[^ ]+')
        
        if [ "$ip" != "$last_ip" ]; then
            last_ip="$ip"
            count=1
        else
            ((count=count+1))
            
            if [ "$count" -gt 3 ]; then
                echo "[ALERT] Possible brute-force attack detected from $last_ip"
                
                curl -s -H "Content-Type: application/json" \
                     -X POST \
                     -d "{\"content\": \"🚨 **[IDS ALERT]** Possible SSH brute-force attack detected!\\n**Source IP:** \`${last_ip}\`\\n**Status:** Threshold exceeded. UFW Block Rule Inserted.\"}" \
                     "$url"
                
                ufw insert 1 deny from "$last_ip"
                count=0
            fi
        fi
    fi
done
