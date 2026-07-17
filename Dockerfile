FROM alpine:latest

WORKDIR /app

# Download PocketBase v0.22.0
ADD https://github.com/pocketbase/pocketbase/releases/download/v0.22.0/pocketbase_0.22.0_linux_amd64.zip /app/

# Unzip and set permissions
RUN unzip pocketbase_0.22.0_linux_amd64.zip
RUN chmod +x pocketbase

# Expose port 8090
EXPOSE 8090

# Run PocketBase
CMD ["./pocketbase", "serve", "--http=0.0.0.0:8090"]
