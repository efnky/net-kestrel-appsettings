# net-kestrel-appsettings 🔴 — Bölüm 4

Dockerfile: aspnet:8.0, port env/EXPOSE YOK. Port **sadece appsettings.json Kestrel:Endpoints:Http:Url=http://+:5005**. App 5005'te dinler (doğrulandı — Kestrel config, base HTTP_PORTS=8080'i ezer).
Beklenen 🔴: komuta regex appsettings.json'ı parse etmez -> port kaçar -> AI fallback / yanlış route -> 503. Gap doğrula.
