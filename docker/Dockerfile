FROM --platform=$BUILDPLATFORM golang:1.27.5-alpine3.25 AS builder

WORKDIR /build

# Копируем только go.mod и go.sum для лучшего кэширования слоёв
COPY ./go.mod ./go.sum ./
RUN go mod download

# Копируем исходники
COPY . .

# Собираем статически скомпилированный бинарник
ARG TARGETOS TARGETARCH
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH \
    go build -trimpath -ldflags="-w -s" -o zenexport .

# Используем минимальный образ с зафиксированной версией
FROM alpine:3.25.1 AS runtime

# Добавляем ca-certificates для HTTPS и создаем непривилегированного пользователя
RUN apk --no-cache add ca-certificates && \
    addgroup -S appgroup && adduser -S appuser -G appgroup

# Используем непривилегированного пользователя
USER appuser

WORKDIR /app

# Определяем точку входа
ENTRYPOINT ["/app/zenexport", "sync", "-d"]

# Релиз использует проверенные бинарники из архивов GoReleaser.
FROM runtime AS release
ARG TARGETARCH
COPY --chmod=755 ${TARGETARCH}/zenexport /app/zenexport

# Обычный docker build и Compose собирают бинарник из исходников.
FROM runtime AS local
COPY --from=builder /build/zenexport /app/zenexport
