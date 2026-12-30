FROM golang:1.25-alpine AS builder

WORKDIR /app

COPY droplet/go.mod ./go.mod
COPY droplet/ ./

RUN go build -o /droplet ./cmd/droplet

FROM alpine:latest

WORKDIR /app

COPY --from=builder /droplet ./droplet

EXPOSE 10000

CMD ["./droplet"]
