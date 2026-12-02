# Reference & links

## Repositories

| Repository | Role |
|------------|------|
| [Observables](https://github.com/Skymly/Observables) | Roslyn source generators, runtime, tests |
| [Observables.Samples](https://github.com/Skymly/Observables.Samples) | Demo applications (NuGet `%%OBS_VERSION%%` by default) |
| [Observables.Docs](https://github.com/Skymly/Observables.Docs) | This documentation site |

## NuGet packages (`%%OBS_VERSION%%`)

| Package ID | Feed |
|------------|------|
| [Observables.Events.R3](https://www.nuget.org/packages/Observables.Events.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.Events.Reactive](https://www.nuget.org/packages/Observables.Events.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.RestAPI.R3](https://www.nuget.org/packages/Observables.RestAPI.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.RestAPI.Reactive](https://www.nuget.org/packages/Observables.RestAPI.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.SignalR.R3](https://www.nuget.org/packages/Observables.SignalR.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.SignalR.Reactive](https://www.nuget.org/packages/Observables.SignalR.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.Mqtt.R3](https://www.nuget.org/packages/Observables.Mqtt.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.Mqtt.Reactive](https://www.nuget.org/packages/Observables.Mqtt.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.Mqtt](https://www.nuget.org/packages/Observables.Mqtt/%%OBS_VERSION%%) | nuget.org |
| [Observables.Mqtt.MQTTnet4](https://www.nuget.org/packages/Observables.Mqtt.MQTTnet4/%%OBS_VERSION%%) | nuget.org |
| [Observables.Mqtt.MQTTnet5](https://www.nuget.org/packages/Observables.Mqtt.MQTTnet5/%%OBS_VERSION%%) | nuget.org |
| [Observables.WebSocket.R3](https://www.nuget.org/packages/Observables.WebSocket.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.WebSocket.Reactive](https://www.nuget.org/packages/Observables.WebSocket.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.Grpc.R3](https://www.nuget.org/packages/Observables.Grpc.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.Grpc.Reactive](https://www.nuget.org/packages/Observables.Grpc.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.Sse.R3](https://www.nuget.org/packages/Observables.Sse.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.Sse.Reactive](https://www.nuget.org/packages/Observables.Sse.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.Nats.R3](https://www.nuget.org/packages/Observables.Nats.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.Nats.Reactive](https://www.nuget.org/packages/Observables.Nats.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.Postgres.R3](https://www.nuget.org/packages/Observables.Postgres.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.Postgres.Reactive](https://www.nuget.org/packages/Observables.Postgres.Reactive/%%OBS_VERSION%%) | nuget.org |
| [Observables.Redis.R3](https://www.nuget.org/packages/Observables.Redis.R3/%%OBS_VERSION%%) | nuget.org |
| [Observables.Redis.Reactive](https://www.nuget.org/packages/Observables.Redis.Reactive/%%OBS_VERSION%%) | nuget.org |

Also published to GitHub Packages (`https://nuget.pkg.github.com/Skymly/index.json`) when using org feed credentials.

## Feature domains (generator repo)

| Domain | R3 generator | Reactive generator | Notes |
|--------|--------------|-------------------|--------|
| Events | `Observables.Events.R3.SourceGenerators` | `Observables.Events.Reactive.SourceGenerators` | Includes classic + routed events (`ObservableRoutedEvents`) |
| RestAPI | `Observables.RestAPI.R3.SourceGenerators` | `Observables.RestAPI.Reactive.SourceGenerators` | Runtime in meta-package |
| SignalR | `Observables.SignalR.R3.SourceGenerators` | `Observables.SignalR.Reactive.SourceGenerators` | Runtime in meta-package |
| Mqtt | `Observables.Mqtt.R3.SourceGenerators` | `Observables.Mqtt.Reactive.SourceGenerators` | Runtime in meta-package |
| WebSocket | `Observables.WebSocket.R3.SourceGenerators` | `Observables.WebSocket.Reactive.SourceGenerators` | Runtime in meta-package |
| Grpc | `Observables.Grpc.R3.SourceGenerators` | `Observables.Grpc.Reactive.SourceGenerators` | Runtime in meta-package |
| Sse | `Observables.Sse.R3.SourceGenerators` | `Observables.Sse.Reactive.SourceGenerators` | Runtime in meta-package |
| Nats | `Observables.Nats.R3.SourceGenerators` | `Observables.Nats.Reactive.SourceGenerators` | Runtime in meta-package |
| Postgres | `Observables.Postgres.R3.SourceGenerators` | `Observables.Postgres.Reactive.SourceGenerators` | Runtime in meta-package |
| Redis | `Observables.Redis.R3.SourceGenerators` | `Observables.Redis.Reactive.SourceGenerators` | Runtime in meta-package |

## External runtimes

- [R3](https://github.com/Cysharp/R3)
- [System.Reactive](https://github.com/dotnet/reactive)

## Diagnostics

See [Diagnostics](diagnostics.md) for each shipped rule, its severity, and the condition that triggers it.
