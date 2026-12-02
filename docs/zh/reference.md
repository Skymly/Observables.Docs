# 参考与链接

## 仓库

| 仓库 | 作用 |
|------|------|
| [Observables](https://github.com/Skymly/Observables) | Roslyn 源生成器、运行时、测试 |
| [Observables.Samples](https://github.com/Skymly/Observables.Samples) | 示例应用（默认 NuGet `%%OBS_VERSION%%`） |
| [Observables.Docs](https://github.com/Skymly/Observables.Docs) | 本文档站点 |

## NuGet 包（`%%OBS_VERSION%%`）

| 包 ID | 源 |
|-------|-----|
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

亦可从 GitHub Packages（`https://nuget.pkg.github.com/Skymly/index.json`）还原（需凭据）。

## 1.x 兼容性

从 1.0.0 起，消费者升级到后续 1.x 版本时可以依赖以下四项契约。

| 契约 | 1.x 兼容范围 |
|------|--------------|
| 运行时程序集 | NuGet 包中已公开的类型和成员保持兼容。 |
| 生成代理 | 文档中受支持的接口形态可以继续生成可用的代理。 |
| 包 ID | 升级时可以保留现有包引用中的 ID。 |
| 编译诊断 | 已发布的诊断 ID 继续表示相同的触发条件。 |

次版本可以新增兼容的 API、代理接口形态、包和诊断。补丁版本可以修复与文档契约不符的行为。移除或重命名公共 API、使已支持的接口形态失效、将包迁移到其他 ID，或改变已有诊断 ID 的含义，都需要发布新的主版本。

## 功能域（生成器仓库）

| 域 | R3 生成器 | Reactive 生成器 | 说明 |
|----|-----------|-----------------|------|
| Events | `Observables.Events.R3.SourceGenerators` | `Observables.Events.Reactive.SourceGenerators` | 含经典与路由事件（`ObservableRoutedEvents`） |
| RestAPI | `Observables.RestAPI.R3.SourceGenerators` | `Observables.RestAPI.Reactive.SourceGenerators` | 运行时在元包内 |
| SignalR | `Observables.SignalR.R3.SourceGenerators` | `Observables.SignalR.Reactive.SourceGenerators` | 运行时在元包内 |
| Mqtt | `Observables.Mqtt.R3.SourceGenerators` | `Observables.Mqtt.Reactive.SourceGenerators` | 运行时在元包内 |
| WebSocket | `Observables.WebSocket.R3.SourceGenerators` | `Observables.WebSocket.Reactive.SourceGenerators` | 运行时在元包内 |
| Grpc | `Observables.Grpc.R3.SourceGenerators` | `Observables.Grpc.Reactive.SourceGenerators` | 运行时在元包内 |
| Sse | `Observables.Sse.R3.SourceGenerators` | `Observables.Sse.Reactive.SourceGenerators` | 运行时在元包内 |
| Nats | `Observables.Nats.R3.SourceGenerators` | `Observables.Nats.Reactive.SourceGenerators` | 运行时在元包内 |
| Postgres | `Observables.Postgres.R3.SourceGenerators` | `Observables.Postgres.Reactive.SourceGenerators` | 运行时在元包内 |
| Redis | `Observables.Redis.R3.SourceGenerators` | `Observables.Redis.Reactive.SourceGenerators` | 运行时在元包内 |

## 外部运行时

- [R3](https://github.com/Cysharp/R3)
- [System.Reactive](https://github.com/dotnet/reactive)

## 诊断

各已发布规则的 ID、严重性和触发条件见[诊断表](diagnostics.md)。
