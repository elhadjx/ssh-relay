FROM alpine:3.22

RUN apk add --no-cache socat \
    && adduser -D -H relay

USER relay

CMD ["sh", "-c", "exec socat -d -d TCP-LISTEN:2222,fork,reuseaddr TCP:${TARGET_HOST}:${TARGET_PORT:-22}"]