FROM golang:1.23-alpine AS build
WORKDIR /src
COPY main.go .
RUN CGO_ENABLED=0 go build -o /out/call-demo main.go

FROM alpine:3.20
COPY --from=build /out/call-demo /call-demo
EXPOSE 8080
ENV PORT=8080
ENTRYPOINT ["/call-demo"]
