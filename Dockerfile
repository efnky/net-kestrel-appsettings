FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY *.csproj ./
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/publish .
# Port env yok, EXPOSE yok -> yalnizca appsettings.json Kestrel Endpoints=5005
USER $APP_UID
ENTRYPOINT ["dotnet", "net-kestrel-appsettings.dll"]
