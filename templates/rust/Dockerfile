ARG RUST_VERSION=1.89

FROM rust:${RUST_VERSION} AS build
WORKDIR /src
COPY . .
RUN cargo build --release --locked -p example-app

FROM gcr.io/distroless/cc-debian12:nonroot
COPY --from=build /src/target/release/example-app /app
EXPOSE 8080
ENTRYPOINT ["/app"]
