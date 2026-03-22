# syntax=docker/dockerfile:1

FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

COPY TajikGanjoor/TajikGanjoor.csproj TajikGanjoor/
COPY RMuseum/RMuseum.csproj RMuseum/
RUN dotnet restore TajikGanjoor/TajikGanjoor.csproj

COPY . .
RUN dotnet publish TajikGanjoor/TajikGanjoor.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime
WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /app/data \
    && curl -fL "https://cp.hadi7546.ir/prot/files/ganjoor.s3db" -o /app/data/ganjoor.s3db

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://0.0.0.0:8080
EXPOSE 8080

ENTRYPOINT ["dotnet", "TajikGanjoor.dll"]
