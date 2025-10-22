## Comando para ejeuctar en windows
```
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=pasword1565" `
   -p 1422:1433 `
   -v sqlserver-volume:/var/opt/mssql `
   --name sqlserverbi `
   -d mcr.microsoft.com/mssql/server:2022-latest

```

## Comando para ejeuctar en linux 
```
 docker run -e "ACCEPT_EULA=Y" -e  "MSSQL_SA_PASSWORD=<Luiscetis91>" \ 
 -p 1422:1423 -- sqlserverBI \ 
 -v sqlserver-volume: /var/opt/mssql \
 -d mcr.microsoft.com/mssql/server:2025-latest
 ```
