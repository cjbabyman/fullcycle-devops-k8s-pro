FROM golang:1.21-alpine AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -o /out/go-api ./

FROM alpine:3.20
WORKDIR /app
COPY --from=build /out/go-api /app/go-api
EXPOSE 8080
ENV PORT=8080
ENTRYPOINT ["/app/go-api"]
