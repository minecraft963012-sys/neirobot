# build stage
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# copy everything
COPY . .

# if your .csproj is in the root, this works.
# if it's inside a folder, скажи — я поправлю путь.
RUN dotnet restore
RUN dotnet publish -c Release -o /app/publish

# run stage
FROM mcr.microsoft.com/dotnet/runtime:10.0
WORKDIR /app
COPY --from=build /app/publish .
ENV DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
ENTRYPOINT ["dotnet", "ConsoleApp4.dll"]
