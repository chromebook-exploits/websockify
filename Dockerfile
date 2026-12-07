FROM rust:1.82-slim AS builder

RUN apt-get update && apt-get install -y pkg-config libssl-dev git && rm -rf /var/lib/apt/lists/*
RUN cargo install --git https://github.com

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y ca-certificates libssl3 && rm -rf /var/lib/apt/lists/*
COPY --from=builder /usr/local/cargo/bin/epoxy-server /usr/local/bin/epoxy-server

# Render sets $PORT automatically; epoxy-server listens on 0.0.0.0:$PORT
CMD ["sh", "-c", "epoxy-server --bind 0.0.0.0:${PORT:-10000}"]
