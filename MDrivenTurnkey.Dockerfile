FROM mcr.microsoft.com/dotnet/sdk:8.0-alpine

RUN apk add --upgrade --no-cache \
        curl \
        unzip \
        musl-locales

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

WORKDIR /app

# Download fixed version Turnkey
RUN curl -O https://downloads.mdriven.net/releases/MDrivenTurnkey_20251206.zip \
    && unzip MDrivenTurnkey_20251206.zip \
    && rm -f MDrivenTurnkey_20251206.zip

COPY ./turnkey-settings ./App_Data

ENTRYPOINT ["dotnet", "StreaminAppCoreWebApp.dll", "-port=5020", "-nohttps"]
