FROM alpine:latest

RUN apk add --no-cache curl unzip && \
    A="https://github.com" && \
    B="/XTLS/Xray-core/releases/latest/download/" && \
    C="Xray-linux-64.zip" && \
    curl -L -o /tmp/xray.zip "${A}${B}${C}" && \
    unzip /tmp/xray.zip -d /usr/local/bin/ && \
    chmod +x /usr/local/bin/xray && \
    rm -rf /tmp/xray.zip

RUN mkdir -p /etc/xray && \
    cat <<EOF > /etc/xray/config.json
{
  "inbounds": [
    {
      "port": 10000,
      "protocol": "vless",
      "settings": {
        "clients": [
          {
            "id": "d342d11e-d424-4583-b36e-524ab1f0afa4"
          }
        ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {
          "path": "/vless"
        }
      }
    }
  ],
  "outbounds": [
    {
      "protocol": "freedom"
    }
  ]
}
EOF

EXPOSE 10000
CMD ["/usr/local/bin/xray", "run", "-c", "/etc/xray/config.json"]
