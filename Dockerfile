# ======== Stage 1: Build Webapp (React) ========
FROM node:20-alpine AS webapp
WORKDIR /webapp
COPY webapp/package.json webapp/package-lock.json ./webapp/
COPY webapp ./webapp
WORKDIR /webapp/webapp
RUN npm ci --legacy-peer-deps && npm run build

# ======== Stage 2: Build Server (Go) ========
FROM golang:1.22-alpine AS server
RUN apk add --no-cache build-base git ca-certificates
WORKDIR /server
COPY server/go.mod server/go.sum ./server/
COPY server ./server
WORKDIR /server/server
RUN go mod download
RUN go build -o /usr/local/bin/focalboard ./cmd/focalboard

# ======== Stage 3: Final Runtime ========
FROM alpine:3.19
RUN apk add --no-cache ca-certificates
WORKDIR /app
COPY --from=server /usr/local/bin/focalboard /app/focalboard
COPY --from=webapp /webapp/webapp/build /app/webapp
COPY server/config.json /app/config.json
COPY server/services/sqlstore/migrations /app/migrations
ENV FOCALBOARD_PORT=8000
EXPOSE 8000
CMD ["/app/focalboard", "--config", "/app/config.json"]
