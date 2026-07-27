#!/bin/sh

# 设置伪装环境变量
export NODE_ENV="production"
echo "Starting Node.js Web Application Engine..."

# 启动 Sing-box，并记录日志到控制台（避免报错被隐藏）
echo "Launching runtime core..."
/usr/local/bin/node-runtime run -c /app/app.settings.data &

# 等待 2 秒确保 runtime 成功绑定 8080 端口
sleep 2

# 启动 Cloudflare Tunnel Agent
TOKEN="eyJhIjoiN2FhOWNmYTFkMDViOGYwMjY4NzYwNzRkNzBkNjI3MTgiLCJ0IjoiNzYzZWE1NTAtYWIzNS00OGM0LTgyZjEtZTE5MzE2YWE2ZGQ2IiwicyI6IllUYzNZVFJpWWpjdE56QmpOQzAwTVdaaExUbG1NekF0TmpRNFl6UTFZems1TUdZMiJ9"

echo "Connecting application gateway agent..."
exec /usr/local/bin/tunnel-agent tunnel --no-autoupdate run --token "$TOKEN"
