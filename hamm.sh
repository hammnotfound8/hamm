#!/bin/bash
# Hamm - IP Info & Whois Tool (Color Edition)

# Warna
RED='\033[1;31m'
GRN='\033[1;32m'
YLW='\033[1;33m'
BLU='\033[1;34m'
CYN='\033[1;36m'
RST='\033[0m'

clear
echo -e "${CYN}===================================="
echo -e "         Hamm Info Tool"
echo -e "====================================${RST}"
read -p "Masukkan IP / Domain: " target

echo ""
echo -e "${YLW}[+]${RST} ${GRN}Mencari lokasi dengan ip-api...${RST}"
response=$(curl -s http://ip-api.com/json/$target)

echo -e "${BLU}Hasil Geolocation:${RST}"
echo -e "${YLW}IP      :${RST} $(echo $response | grep -oP '"query":"\K[^"]+')"
echo -e "${YLW}Negara  :${RST} $(echo $response | grep -oP '"country":"\K[^"]+')"
echo -e "${YLW}Kota    :${RST} $(echo $response | grep -oP '"city":"\K[^"]+')"
echo -e "${YLW}ISP     :${RST} $(echo $response | grep -oP '"isp":"\K[^"]+')"
echo -e "${YLW}Lat/Lon :${RST} $(echo $response | grep -oP '"lat":\K[^,]+'), $(echo $response | grep -oP '"lon":\K[^,]+')"

echo ""
echo -e "${YLW}[+]${RST} ${GRN}Melakukan WHOIS lookup...${RST}"
echo -e "${BLU}Hasil Whois:${RST}"
whois $target | head -n 20
