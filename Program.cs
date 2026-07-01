var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/", () => "net-kestrel-appsettings (port sadece appsettings Kestrel Endpoints=5005)");
app.Run();
