FROM golang:1.27-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder
WORKDIR /src
COPY go.mod ./
COPY main.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/nature-remo .
RUN mkdir -p /out/data && chown 1000:1000 /out/data

FROM scratch
COPY --from=builder /out/nature-remo /nature-remo
COPY --from=builder --chown=1000:1000 /out/data /data
USER 1000:1000
ENV DATA_DIR=/data LISTEN_ADDR=:8080
EXPOSE 8080
ENTRYPOINT ["/nature-remo"]
