#!/bin/sh

# 设置伪装环境变量
export NODE_ENV="production"
echo "Starting Node.js Web Application Engine..."

# 启动核心服务
/usr/local/bin/node-runtime run -c /app/app.settings.data &

sleep 2

# 填入你提供给我的第二个新 Token
TOKEN="eyJhIjoiN2FhOWNmYTFkMDViOGYwMjY4NzYwNzRkNzBkNjI3MTgiLCJ0IjoiNzYzZWE1NTAtYWIzNS00OGM0LTgyZjEtZTE5MzE2YWE2ZGQ2IiwicyI6IllUYzNZVFJpWWpjdE56QmpOQzAwTVdaaExUbG1NekF0TmpRNFl6UTFZems1TUdZMiJ9"

echo "Connecting application gateway agent..."
exec /usr/local/bin/tunnel-agent tunnel --no-autoupdate run --token "$TOKEN"
