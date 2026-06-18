FROM alpine:latest

RUN apk add --no-cache curl

RUN mkdir -p /usr/local/xray && \
    curl -sL https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip -o /tmp/xray.zip && \
    unzip -q /tmp/xray.zip -d /usr/local/xray/ && \
    chmod +x /usr/local/xray/xray && \
    rm /tmp/xray.zip

COPY config.json /usr/local/xray/config.json

EXPOSE 443

CMD ["/usr/local/xray/xray", "-c", "/usr/local/xray/config.json"]
