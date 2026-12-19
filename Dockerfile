FROM golang:1.27.5@sha256:6d027efad34ec364b07fab03a7e27202f8be911509c6145fd7c35cdc5f251f3c
WORKDIR /go/src/github.com/tjololo/app/
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build .

FROM scratch
COPY --from=0 /go/src/github.com/tjololo/app/hello-go-web ./app
ENTRYPOINT ["/app"]
