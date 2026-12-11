FROM alpine:3.20
RUN apk add --no-cache curl && echo built > /built
CMD ["sh", "-c", "cat /built && curl --version | head -1"]
