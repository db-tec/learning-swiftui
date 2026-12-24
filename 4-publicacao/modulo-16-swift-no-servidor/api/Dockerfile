# Etapa 1: compila o servidor
FROM swift:6.2-noble AS compilacao
WORKDIR /app
COPY . .
RUN swift build -c release --product App --static-swift-stdlib

# Etapa 2: leva só o programa pronto
FROM ubuntu:noble
RUN apt-get update && apt-get install -y ca-certificates tzdata && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=compilacao /app/.build/release/App ./App
USER nobody
EXPOSE 8080
CMD ["./App", "serve", "--env", "production", "--hostname", "0.0.0.0", "--port", "8080"]
