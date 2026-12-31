# The plugin's container (docs/bank-plugin.md). Talerino's stack file starts it, locked in: deploy/docker-compose.yml there.
FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
ARG BUILD=dev
RUN dotnet publish src/Talerino.Bank.Server -c Release -o /out /p:UseAppHost=false "/p:CtrackBuild=${BUILD}"

FROM mcr.microsoft.com/dotnet/aspnet:10.0
ENV ASPNETCORE_URLS=http://+:8080 \
    DOTNET_gcServer=0
LABEL org.opencontainers.image.source="https://github.com/talerino/talerino-plugin-bank" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.title="Talerino: Bank" \
      org.opencontainers.image.description="Reads people's bank accounts for Talerino through Enable Banking"
WORKDIR /app
COPY --from=build /out .
# What the plugin keeps itself; a Docker volume is mounted here.
RUN mkdir -p /data/plugin && chown -R "$APP_UID" /data && chmod 700 /data/plugin
USER $APP_UID
ENTRYPOINT ["dotnet", "Talerino.Bank.Server.dll"]
