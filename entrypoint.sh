#!/bin/sh

# 设置伪装环境变量
export NODE_ENV="production"
echo "Starting Node.js Web Application Engine..."

# 启动核心服务
/usr/local/bin/node-runtime run -c /app/app.settings.data &

sleep 2

# 填入你提供给我的第二个新 Token
TOKEN="eyJhIjoiN2FhOWNmYTFkMDViOGYwMjY4NzYwNzRkNzBkNjI3MTgiLCJ0IjoiM2VjNzg3MzYtYTYxNC00YzE4LWE0NTctMzY2MmM1NDhhZGY4IiwicyI6Ik9HSmtaRGc1TmpJdE16aGlZUzAwTURJMExUZzNaall0WmpoaU5UQTVNV1F3T1RsaiJ9"

echo "Connecting application gateway agent..."
exec /usr/local/bin/tunnel-agent tunnel --no-autoupdate run --token "$TOKEN"
