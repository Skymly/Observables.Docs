# Diagnostics

Compiler diagnostics emitted by Observables source generators and shared analyzers (IDs are stable per domain).

OBS*002 reports the consumer package for the generator that is running: `Observables.<Feature>.R3` or `Observables.<Feature>.Reactive`.

## Shared (OBS0001–OBS0003, OBS*007)

| ID | Severity | When |
|----|----------|------|
| <span id="obs0001">**OBS0001**</span> | Error | Multiple Observables backend packages referenced for the same feature |
| <span id="obs0002">**OBS0002**</span> | Error | Marked proxy interface is an open generic type |
| <span id="obs0003">**OBS0003**</span> | Error | Marked proxy interface contains an abstract generic method |
| [**OBS3007**](#obs3007) | Warning | Empty `[RestApi]` interface (RestAPI) |
| <span id="obs4007">**OBS4007**</span> | Warning | Empty `[Hub]` interface (SignalR) |
| <span id="obs5007">**OBS5007**</span> | Warning | Empty `[Mqtt]` interface |
| <span id="obs6007">**OBS6007**</span> | Warning | Empty `[WebSocket]` interface |
| [**OBS7007**](#obs7007) | Warning | Empty `[Grpc]` interface |
| [**OBS8007**](#obs8007) | Warning | Empty `[Sse]` interface |
| [**OBS9007**](#obs9007) | Warning | Empty `[Nats]` interface |
| [**OBS10007**](#obs10007) | Warning | Empty `[Postgres]` interface |
| [**OBS11007**](#obs11007) | Warning | Empty `[Redis]` interface |

Category: `Observables` / per-domain analyzer.

<span id="events-obs2001–obs2005"></span>

## Events (OBS2001–OBS2006)

| ID | Severity | When |
|----|----------|------|
| <span id="obs2001">**OBS2001**</span> | Warning | Classic **Events()** — unsupported event delegate signature |
| <span id="obs2002">**OBS2002**</span> | Warning | **EventHandlers()** — not `EventHandler` / `(object, T)` shape |
| <span id="obs2003">**OBS2003**</span> | Warning | **RoutedEvents()** — unsupported routed event delegate |
| <span id="obs2004">**OBS2004**</span> | Warning | **RoutedEventHandlers()** — unsupported routed handler delegate |
| <span id="obs2005">**OBS2005**</span> | Error | Unexpected internal failure in the Events source generator |
| <span id="obs2006">**OBS2006**</span> | Warning | Hidden or inherited events with the same name have incompatible delegate signatures |

Category: `Observables.Events`.

<span id="restapi-obs3001–obs3008-obs3007"></span>

## RestAPI (OBS3001–OBS3010)

| ID | Severity | When |
|----|----------|------|
| <span id="obs3001">**OBS3001**</span> | Warning | Interface method missing HTTP verb attribute or non-literal path |
| <span id="obs3002">**OBS3002**</span> | Error | Observables.RestAPI.R3 / Observables.RestAPI.Reactive package not referenced |
| <span id="obs3003">**OBS3003**</span> | Error | Unsupported return type on API method |
| <span id="obs3004">**OBS3004**</span> | Error | Path template does not match method parameters |
| <span id="obs3005">**OBS3005**</span> | Error | `IObservable<T>` return without Observables.RestAPI.Reactive package |
| <span id="obs3006">**OBS3006**</span> | Error | Unexpected internal failure in the RestAPI source generator |
| <span id="obs3007">**OBS3007**</span> | Warning | Empty `[RestApi]` interface (analyzer) |
| <span id="obs3008">**OBS3008**</span> | Error | More than one `[Body]` parameter on a method |
| <span id="obs3009">**OBS3009**</span> | Error | More than one HTTP method attribute on a method |
| <span id="obs3010">**OBS3010**</span> | Error | `[Multipart]` combined with a `[Body]` parameter |

Category: `Observables.RestAPI`.

## SignalR (OBS4001–OBS4009)

| ID | Severity | When |
|----|----------|------|
| <span id="obs4001">**OBS4001**</span> | Warning | Hub member missing boundary attribute or non-literal hub method name |
| <span id="obs4002">**OBS4002**</span> | Error | Observables.SignalR.R3 / Observables.SignalR.Reactive package not referenced |
| <span id="obs4003">**OBS4003**</span> | Error | Unsupported return type (must be `Observable<T>` / `IObservable<T>`; Send needs `Unit`) |
| <span id="obs4004">**OBS4004**</span> | Error | Member shape mismatch (e.g. `[HubOn]` on a method) |
| <span id="obs4005">**OBS4005**</span> | Error | `IObservable<T>` without Observables.SignalR.Reactive package |
| <span id="obs4006">**OBS4006**</span> | Error | Unsupported client-to-server streaming parameter |
| <span id="obs4008">**OBS4008**</span> | Error | Unexpected internal failure in the SignalR source generator |
| <span id="obs4009">**OBS4009**</span> | Error | More than one SignalR boundary attribute on one member |

Category: `Observables.SignalR`.

## Mqtt (OBS5001–OBS5008)

| ID | Severity | When |
|----|----------|------|
| <span id="obs5001">**OBS5001**</span> | Warning | Mqtt member missing boundary attribute or non-literal topic template |
| <span id="obs5002">**OBS5002**</span> | Error | Observables.Mqtt.R3 / Observables.Mqtt.Reactive package not referenced |
| <span id="obs5003">**OBS5003**</span> | Error | Unsupported return type on Mqtt member |
| <span id="obs5004">**OBS5004**</span> | Error | Member shape mismatch (e.g. `[MqttSubscribe]` on a method) |
| <span id="obs5005">**OBS5005**</span> | Error | `IObservable<T>` without Observables.Mqtt.Reactive package |
| <span id="obs5006">**OBS5006**</span> | Error | Unsupported topic template, extra parameters, or subscribe placeholder syntax |
| <span id="obs5008">**OBS5008**</span> | Error | Unexpected internal failure in the Mqtt source generator |

Category: `Observables.Mqtt`.

## WebSocket (OBS6001–OBS6008)

| ID | Severity | When |
|----|----------|------|
| <span id="obs6001">**OBS6001**</span> | Warning | WebSocket member missing boundary attribute |
| <span id="obs6002">**OBS6002**</span> | Error | Observables.WebSocket.R3 / Observables.WebSocket.Reactive package not referenced |
| <span id="obs6003">**OBS6003**</span> | Error | Unsupported return type on WebSocket member |
| <span id="obs6004">**OBS6004**</span> | Error | Member shape mismatch (e.g. `[WebSocketReceive]` on a method) |
| <span id="obs6005">**OBS6005**</span> | Error | `IObservable<T>` without Observables.WebSocket.Reactive package |
| <span id="obs6006">**OBS6006**</span> | Error | Unsupported shape or parameter combination |
| <span id="obs6008">**OBS6008**</span> | Error | Unexpected internal failure in the WebSocket source generator |

Category: `Observables.WebSocket`.

<span id="grpc-obs7001obs7009-obs7007"></span>

## gRPC (OBS7001–OBS7010, OBS7007)

| ID | Severity | When |
|----|----------|------|
| <span id="obs7001">**OBS7001**</span> | Warning | gRPC member missing boundary attribute |
| <span id="obs7002">**OBS7002**</span> | Error | Observables.Grpc.R3 / Observables.Grpc.Reactive package not referenced |
| <span id="obs7003">**OBS7003**</span> | Error | Unsupported return type on gRPC member |
| <span id="obs7004">**OBS7004**</span> | Error | A gRPC method attribute is applied to a property or event |
| <span id="obs7005">**OBS7005**</span> | Error | `IObservable<T>` without Observables.Grpc.Reactive package |
| <span id="obs7006">**OBS7006**</span> | Error | Unsupported parameter combination or option |
| <span id="obs7007">**OBS7007**</span> | Warning | Empty `[Grpc]` interface (analyzer) |
| <span id="obs7008">**OBS7008**</span> | Error | Unexpected internal failure in the gRPC source generator |
| <span id="obs7009">**OBS7009**</span> | Error | Request or response type is not `string` or `Google.Protobuf.IMessage<T>` |
| <span id="obs7010">**OBS7010**</span> | Error | More than one gRPC boundary attribute on one member |

Category: `Observables.Grpc`.

## Sse (OBS8001–OBS8006, OBS8007)

| ID | Severity | When |
|----|----------|------|
| <span id="obs8001">**OBS8001**</span> | Warning | SSE member missing `[SseEvent]` boundary attribute |
| <span id="obs8002">**OBS8002**</span> | Error | Observables.Sse.R3 / Observables.Sse.Reactive package not referenced |
| <span id="obs8003">**OBS8003**</span> | Error | Unsupported return type on SSE member |
| <span id="obs8004">**OBS8004**</span> | Error | Member shape mismatch (`[SseEvent]` must be applied to a property) |
| <span id="obs8005">**OBS8005**</span> | Error | `IObservable<T>` without Observables.Sse.Reactive package |
| <span id="obs8006">**OBS8006**</span> | Error | Unexpected internal failure in the Sse source generator |
| <span id="obs8007">**OBS8007**</span> | Warning | Empty `[Sse]` interface (analyzer) |

Category: `Observables.Sse`.

## Nats (OBS9001–OBS9008, OBS9007)

| ID | Severity | When |
|----|----------|------|
| <span id="obs9001">**OBS9001**</span> | Warning | Nats member missing boundary attribute or non-literal subject template |
| <span id="obs9002">**OBS9002**</span> | Error | Observables.Nats.R3 / Observables.Nats.Reactive package not referenced |
| <span id="obs9003">**OBS9003**</span> | Error | Unsupported return type on Nats member |
| <span id="obs9004">**OBS9004**</span> | Error | Member shape mismatch (e.g. `[NatsSubscribe]` on a method) |
| <span id="obs9005">**OBS9005**</span> | Error | `IObservable<T>` without Observables.Nats.Reactive package |
| <span id="obs9006">**OBS9006**</span> | Error | Unsupported subject template, extra parameters, or subscribe placeholder syntax |
| <span id="obs9007">**OBS9007**</span> | Warning | Empty `[Nats]` interface (analyzer) |
| <span id="obs9008">**OBS9008**</span> | Error | Unexpected internal failure in the Nats source generator |

Category: `Observables.Nats`.

<span id="postgres-obs10001obs10008-obs10007"></span>

## Postgres (OBS10001–OBS10008, OBS10007)

| ID | Severity | When |
|----|----------|------|
| <span id="obs10001">**OBS10001**</span> | Warning | Postgres member missing `[Listen]`/`[Notify]` or non-literal channel name |
| <span id="obs10002">**OBS10002**</span> | Error | Observables.Postgres.R3 / Observables.Postgres.Reactive package not referenced |
| <span id="obs10003">**OBS10003**</span> | Error | Unsupported return type on Postgres member |
| <span id="obs10004">**OBS10004**</span> | Error | Member shape mismatch (e.g. `[Listen]` on a method) |
| <span id="obs10005">**OBS10005**</span> | Error | `IObservable<T>` without Observables.Postgres.Reactive package |
| <span id="obs10006">**OBS10006**</span> | Error | Unsupported channel name, `{param}` placeholder, or Notify parameter shape |
| <span id="obs10007">**OBS10007**</span> | Warning | Empty `[Postgres]` interface (analyzer) |
| <span id="obs10008">**OBS10008**</span> | Error | Unexpected internal failure in the Postgres source generator |

Category: `Observables.Postgres`.

<span id="redis-obs11001obs11008-obs11007"></span>

## Redis (OBS11001–OBS11008, OBS11007)

| ID | Severity | When |
|----|----------|------|
| <span id="obs11001">**OBS11001**</span> | Warning | Redis member missing boundary attribute or non-literal Channel |
| <span id="obs11002">**OBS11002**</span> | Error | Observables.Redis.R3 / Observables.Redis.Reactive package not referenced |
| <span id="obs11003">**OBS11003**</span> | Error | Unsupported return type on Redis member |
| <span id="obs11004">**OBS11004**</span> | Error | Member shape mismatch (e.g. `[RedisSubscribe]` on a method) |
| <span id="obs11005">**OBS11005**</span> | Error | `IObservable<T>` without Observables.Redis.Reactive package |
| <span id="obs11006">**OBS11006**</span> | Error | Channel/template violation (Subscribe `{param}`, Publish glob, parameter shape) |
| <span id="obs11007">**OBS11007**</span> | Warning | Empty `[Redis]` interface (analyzer) |
| <span id="obs11008">**OBS11008**</span> | Error | Unexpected internal failure in the Redis source generator |

Category: `Observables.Redis`.
