pkg install curl -y

cat << 'EOF' > hamm.sh
#!/bin/bash
# Tools sederhana bernama hamm

echo "=== Hamm IP Info Tool ==="
read -p "Masukkan IP atau domain: " target

# ambil data dari ip-api
response=$(curl -s http://ip-api.com/json/$target)

echo "Hasil:"
echo $response | grep -oP '"query":"\K[^"]+'
echo "Negara: " $(echo $response | grep -oP '"country":"\K[^"]+')
echo "Kota   : " $(echo $response | grep -oP '"city":"\K[^"]+')
echo "ISP    : " $(echo $response | grep -oP '"isp":"\K[^"]+')
echo "Lat/Lon: " $(echo $response | grep -oP '"lat":\K[^,]+'), $(echo $response | grep -oP '"lon":\K[^,]+')
EOF

chmod +x hamm.sh
mv hamm.sh /data/data/com.termux/files/usr/bin/hamm
