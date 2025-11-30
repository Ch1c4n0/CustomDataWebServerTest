#!/bin/bash

# --- 1. CONFIGURACAO E INSTALACAO DO APACHE ---
sudo apt update -y
sudo apt install apache2 -y

# --- 2. OBTENCAO DE VARIAVEIS ---
HOSTNAME=$(hostname)
PRIVATE_IP=$(ip -o -4 addr show eth0 | awk '{print $4}' | cut -d/ -f1)


# --- 3. CRIACAO DA PAGINA HTML COM DESIGN MODERNO E COMPACTADO ---

# Nota: A flag '-' em '<<-EOF' permite TABs no inicio das linhas, 
# mas o conteudo do HTML/CSS foi compactado em uma unica linha.
cat <<-EOF | sudo tee /var/www/html/index.html
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Gaijin Azure</title><style>body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background-color:#f0f8ff;color:#333;margin:0;display:flex;justify-content:center;align-items:center;min-height:100vh;}.container{background-color:#ffffff;padding:40px 60px;border-radius:8px;box-shadow:0 4px 12px rgba(0,0,0,0.1);text-align:center;max-width:550px;width:90%;border-left:5px solid #0078d4;}h1{color:#0078d4;margin-bottom:5px;font-weight:600;font-size:2em;}.subheader{font-size:1em;color:#555;margin-bottom:25px;}.info-box{margin-top:20px;border-top:1px solid #eee;padding-top:20px;display:flex;flex-direction:column;gap:12px;}.info-item{display:flex;justify-content:space-between;font-size:1.1em;padding:10px;background-color:#e6f2ff;border-radius:4px;}.info-label{font-weight:bold;color:#005a9e;}.info-value{color:#333;}</style></head><body><div class="container"><h1>Gaijin Azure</h1><p class="subheader">Test Page for Apache2 on Azure VM</p><div class="info-box"><div class="info-item"><span class="info-label">Hostname:</span><span class="info-value">${HOSTNAME}</span></div><div class="info-item"><span class="info-label">Private IP:</span><span class="info-value">${PRIVATE_IP}</span></div></div><p style="margin-top:25px;font-size:0.9em;color:#999;">Apache Server is running. OK!</p></div></body></html>
EOF

# --- 4. REINICIA APACHE E GARANTE O SERVICO ---
sudo systemctl restart apache2
