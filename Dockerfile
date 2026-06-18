FROM alpine:latest

RUN apk add --no-cache curl unzip bash

RUN mkdir -p /usr/local/xray && \
    curl -sL https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip -o /tmp/xray.zip && \
    unzip -q /tmp/xray.zip -d /usr/local/xray/ && \
    chmod +x /usr/local/xray/xray && \
    rm /tmp/xray.zip

COPY config.json /usr/local/xray/config.json

EXPOSE 443
EXPOSE 8888

CMD PORT=${PORT:-443} && \
    sed -i "s/\"port\": 443/\"port\": $PORT/" /usr/local/xray/config.json && \
    echo "Starting Xray on port $PORT..." && \
    /usr/local/xray/xray -c /usr/local/xray/config.json
