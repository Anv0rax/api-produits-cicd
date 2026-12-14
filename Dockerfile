# Étape 1 : compiler et publier l'API
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish src/API_Produits/API_Produits.csproj -c Release -o /app/publish

# Étape 2 : image finale, plus légère
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

ENTRYPOINT ["dotnet", "API_Produits.dll"]
