FROM mcr.microsoft.com/dotnet/sdk:8.0-alpine

RUN apk add --upgrade --no-cache \
        curl \
        unzip

WORKDIR /app

# Download fixed version MDriven Server
RUN curl -O https://downloads.mdriven.net/releases/MDrivenServer_20251206.zip \
    && unzip MDrivenServer_20251206.zip \
    && rm -f MDrivenServer_20251206.zip

ENTRYPOINT ["dotnet", "AppCompleteGenericCore.dll", "-port=5010", "-nohttps"]
