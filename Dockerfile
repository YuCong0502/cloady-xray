FROM alpine:latest
RUN apk add --no-cache ca-certificates tzdata curl unzip && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && unzip /tmp/xray.zip -d /tmp/xray && cp /tmp/xray/xray /usr/bin/xray && chmod +x /usr/bin/xray && rm -rf /tmp/xray.zip /tmp/xray && apk del curl unzip
COPY config.json /etc/xray/config.json
EXPOSE 3000
CMD ["/usr/bin/xray", "run", "-c", "/etc/xray/config.json"]
