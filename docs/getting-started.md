# Getting started

## Prerequisites

- [.NET SDK](https://dotnet.microsoft.com/download) — **.NET 8** for libraries and samples; **.NET 10** for the generator repo Nuke build (`global.json`)
- Git

## NuGet packages

**`%%OBS_VERSION%%`** is on [nuget.org](https://www.nuget.org/packages/Observables.Events.R3) (**20** meta-packages: Events, RestAPI, SignalR, Mqtt, WebSocket, Grpc, Sse, Nats, Postgres, and Redis). Each feature ships two packages (R3 and System.Reactive):

| Package | Use when |
|---------|----------|
| `Observables.Events.R3` | Classic / routed CLR events → R3 |
| `Observables.Events.Reactive` | Same → `IObservable<T>` |
| `Observables.RestAPI.R3` | Declarative HTTP → `Task` + R3 `Observable<T>` |
| `Observables.RestAPI.Reactive` | Same → System.Reactive |
| `Observables.SignalR.R3` | SignalR hub client → R3 |
| `Observables.SignalR.Reactive` | Same → System.Reactive |
| `Observables.Mqtt.R3` | MQTT topic proxy → R3 |
| `Observables.Mqtt.Reactive` | Same → System.Reactive |
| `Observables.WebSocket.R3` | WebSocket client proxy → R3 |
| `Observables.WebSocket.Reactive` | Same → System.Reactive |
| `Observables.Grpc.R3` | gRPC client proxy → R3 |
| `Observables.Grpc.Reactive` | Same → System.Reactive |
| `Observables.Sse.R3` | Server-Sent Events proxy → R3 |
| `Observables.Sse.Reactive` | Same → System.Reactive |
| `Observables.Nats.R3` | Core NATS subject proxy → R3 |
| `Observables.Nats.Reactive` | Same → System.Reactive |
| `Observables.Postgres.R3` | PostgreSQL LISTEN/NOTIFY → R3 |
| `Observables.Postgres.Reactive` | Same → System.Reactive |
| `Observables.Redis.R3` | Redis Pub/Sub → R3 |
| `Observables.Redis.Reactive` | Same → System.Reactive |

Preview releases use **Git tag + NuGet only** (no GitHub Release). Always add the matching reactive runtime yourself (`R3` or `System.Reactive`).

### Events (R3)

```xml
<PackageReference Include="Observables.Events.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.Events.R3;
using R3;

var source = new ClickSource();
source.Events().Click.Subscribe(_ => Console.WriteLine("Clicked"));
```

Routed UI events (Avalonia, etc.) are included in **Events**; enable with `<ObservableRoutedEvents>true</ObservableRoutedEvents>` in your project (see [Events](events.md#routed-events-avalonia--wpf)).

### RestAPI (R3)

```xml
<PackageReference Include="Observables.RestAPI.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.RestAPI;
using R3;

var api = RestService.For<IMyApi>(httpClient);
User user = await api.GetUserAsync(42);
User reactive = await api.GetUserObservable(7).FirstAsync();
```

### SignalR (R3)

See [SignalR](signalr.md).

```xml
<PackageReference Include="Observables.SignalR.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="Microsoft.AspNetCore.SignalR.Client" Version="8.0.8" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.SignalR;
using R3;

var hub = HubService.For<IMyHub>(hubConnection);
```

### Mqtt (R3)

See [Mqtt](mqtt.md).

```xml
<PackageReference Include="Observables.Mqtt.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="Observables.Mqtt.MQTTnet4" Version="%%OBS_VERSION%%" />
<PackageReference Include="R3" Version="1.3.1" />
```

This example uses MQTTnet 4. Choose the adapter for your client's major version. [MQTT package guide](mqtt.md#packages)

```csharp
using Observables.Mqtt;
using Observables.Mqtt.MQTTnet4;
using R3;

var topics = MqttService.For<IMyTopics>(MqttNetTransport.Wrap(mqttClient));
```

### WebSocket (R3)

See [WebSocket](websocket.md).

```xml
<PackageReference Include="Observables.WebSocket.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.WebSocket;
using R3;

var hub = WebSocketService.For<IMyHub>(clientWebSocket);
```

### gRPC (R3)

See [gRPC](grpc.md).

```xml
<PackageReference Include="Observables.Grpc.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="Grpc.Net.Client" Version="2.67.0" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.Grpc;
using Grpc.Net.Client;
using R3;

var channel = GrpcChannel.ForAddress("https://localhost:5001");
var client = GrpcService.For<IMyService>(channel.CreateCallInvoker());
```

### Sse (R3)

See [Sse](sse.md).

```xml
<PackageReference Include="Observables.Sse.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.Sse;
using R3;

var feed = SseService.For<IPriceFeed>(new SseConnection(httpClient, endpoint));
using var sub = feed.Prices.Subscribe(tick => Console.WriteLine(tick));
```

### Nats (R3)

See [Nats](nats.md).

```xml
<PackageReference Include="Observables.Nats.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="NATS.Client.Core" Version="2.8.1" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.Nats;
using R3;

var hub = NatsService.For<IMyHub>(natsConnection);
```

### Postgres (R3)

See [Postgres](postgres.md).

```xml
<PackageReference Include="Observables.Postgres.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="Npgsql" Version="10.0.3" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.Postgres;
using Npgsql;
using R3;

await using var connection = new NpgsqlConnection(
    "Host=localhost;Database=app;Username=app;Password=…;Pooling=false;Keepalive=30");
await connection.OpenAsync();
var hub = PostgresService.For<IMyHub>(connection);
```

### Redis (R3)

See [Redis](redis.md).

```xml
<PackageReference Include="Observables.Redis.R3" Version="%%OBS_VERSION%%" />
<PackageReference Include="StackExchange.Redis" Version="2.8.41" />
<PackageReference Include="R3" Version="1.3.0" />
```

```csharp
using Observables.Redis;
using R3;
using StackExchange.Redis;

await using var mux = await ConnectionMultiplexer.ConnectAsync("localhost:6379");
var hub = RedisService.For<IMyHub>(mux);
```

## Clone layout (optional)

For generator development, place repositories as siblings under the **Observables** project folder:

```
<workspace-root>/
  Skymly/
    Observables/
      Observables/
      Observables.Samples/
      Observables.Docs/
```

[Observables.Samples](https://github.com/Skymly/Observables.Samples) defaults to NuGet; use `-p:UseLocalObservables=true` when `../Observables` exists.

## Build the generator solution

```powershell
cd Observables
dotnet build Observables.slnx
dotnet run --project build/_build.csproj -- --target Ci --configuration Release
```

## Documentation site (this repo)

```bash
cd Observables.Docs
npm install
npm run docs:dev
```
