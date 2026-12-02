# 诊断

Observables 源生成器与共享分析器在编译期报告的诊断 ID（按功能域分段）。

OBS*002 报告正在运行的生成器对应的消费者包：`Observables.<Feature>.R3` 或 `Observables.<Feature>.Reactive`。

## 共享（OBS0001–OBS0003、OBS*007）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs0001">**OBS0001**</span> | 错误 | 同一功能域引用了多个 Observables 后端包 |
| <span id="obs0002">**OBS0002**</span> | 错误 | 带标记的代理接口是开放泛型 |
| <span id="obs0003">**OBS0003**</span> | 错误 | 带标记的代理接口包含抽象泛型方法 |
| [**OBS3007**](#obs3007) | 警告 | 空 `[RestApi]` 接口（RestAPI） |
| <span id="obs4007">**OBS4007**</span> | 警告 | 空 `[Hub]` 接口（SignalR） |
| <span id="obs5007">**OBS5007**</span> | 警告 | 空 `[Mqtt]` 接口 |
| <span id="obs6007">**OBS6007**</span> | 警告 | 空 `[WebSocket]` 接口 |
| [**OBS7007**](#obs7007) | 警告 | 空 `[Grpc]` 接口 |
| [**OBS8007**](#obs8007) | 警告 | 空 `[Sse]` 接口 |
| [**OBS9007**](#obs9007) | 警告 | 空 `[Nats]` 接口 |
| [**OBS10007**](#obs10007) | 警告 | 空 `[Postgres]` 接口 |
| [**OBS11007**](#obs11007) | 警告 | 空 `[Redis]` 接口 |

类别：`Observables` / 各域分析器。

<span id="events-obs2001–obs2005"></span>

## Events（OBS2001–OBS2006）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs2001">**OBS2001**</span> | 警告 | 经典 **Events()** — 不支持的委托签名 |
| <span id="obs2002">**OBS2002**</span> | 警告 | **EventHandlers()** — 非 EventHandler / `(object, T)` 形态 |
| <span id="obs2003">**OBS2003**</span> | 警告 | **RoutedEvents()** — 不支持的路由事件委托 |
| <span id="obs2004">**OBS2004**</span> | 警告 | **RoutedEventHandlers()** — 不支持的路由处理器委托 |
| <span id="obs2005">**OBS2005**</span> | 错误 | Events 源生成器发生意外内部错误 |
| <span id="obs2006">**OBS2006**</span> | 警告 | 隐藏或继承的同名事件使用了不兼容的委托签名 |

类别：`Observables.Events`。

<span id="restapi-obs3001–obs3008、obs3007"></span>

## RestAPI（OBS3001–OBS3010）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs3001">**OBS3001**</span> | 警告 | 接口方法缺少 HTTP 特性或 path 非常量 |
| <span id="obs3002">**OBS3002**</span> | 错误 | 未引用 Observables.RestAPI.R3 / Observables.RestAPI.Reactive 消费者包 |
| <span id="obs3003">**OBS3003**</span> | 错误 | 不支持的返回类型 |
| <span id="obs3004">**OBS3004**</span> | 错误 | 路径模板与参数不匹配 |
| <span id="obs3005">**OBS3005**</span> | 错误 | 返回 `IObservable<T>` 但未引用 Observables.RestAPI.Reactive |
| <span id="obs3006">**OBS3006**</span> | 错误 | RestAPI 源生成器发生意外内部错误 |
| <span id="obs3007">**OBS3007**</span> | 警告 | 空 `[RestApi]` 接口（分析器） |
| <span id="obs3008">**OBS3008**</span> | 错误 | 同一方法声明了多个 `[Body]` 参数 |
| <span id="obs3009">**OBS3009**</span> | 错误 | 同一方法声明了多个 HTTP 方法特性 |
| <span id="obs3010">**OBS3010**</span> | 错误 | 同一方法同时声明 `[Multipart]` 和 `[Body]` 参数 |

类别：`Observables.RestAPI`。

## SignalR（OBS4001–OBS4009）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs4001">**OBS4001**</span> | 警告 | Hub 成员缺少边界特性或 hub 方法名非常量 |
| <span id="obs4002">**OBS4002**</span> | 错误 | 未引用 Observables.SignalR.R3 / Observables.SignalR.Reactive 消费者包 |
| <span id="obs4003">**OBS4003**</span> | 错误 | 不支持的返回类型（须为 `Observable<T>` / `IObservable<T>`；Send 须 `Unit`） |
| <span id="obs4004">**OBS4004**</span> | 错误 | 成员形态与特性不匹配（如方法上使用 `[HubOn]`） |
| <span id="obs4005">**OBS4005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.SignalR.Reactive |
| <span id="obs4006">**OBS4006**</span> | 错误 | 不支持的客户端→服务端流式参数 |
| <span id="obs4008">**OBS4008**</span> | 错误 | SignalR 源生成器发生意外内部错误 |
| <span id="obs4009">**OBS4009**</span> | 错误 | 同一成员声明了多个 SignalR 边界特性 |

类别：`Observables.SignalR`。

## Mqtt（OBS5001–OBS5008）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs5001">**OBS5001**</span> | 警告 | Mqtt 成员缺少边界特性或主题模板非常量 |
| <span id="obs5002">**OBS5002**</span> | 错误 | 未引用 Observables.Mqtt.R3 / Observables.Mqtt.Reactive 消费者包 |
| <span id="obs5003">**OBS5003**</span> | 错误 | 不支持的返回类型 |
| <span id="obs5004">**OBS5004**</span> | 错误 | 成员形态与特性不匹配（如方法上使用 `[MqttSubscribe]`） |
| <span id="obs5005">**OBS5005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.Mqtt.Reactive |
| <span id="obs5006">**OBS5006**</span> | 错误 | 不支持的主题模板、多余参数或订阅占位符语法 |
| <span id="obs5008">**OBS5008**</span> | 错误 | Mqtt 源生成器发生意外内部错误 |

类别：`Observables.Mqtt`。

## WebSocket（OBS6001–OBS6008）

| ID | 级别 | 场景 |
|----|--------|----------|
| <span id="obs6001">**OBS6001**</span> | 警告 | WebSocket 成员缺少边界特性 |
| <span id="obs6002">**OBS6002**</span> | 错误 | 未引用 Observables.WebSocket.R3 / Observables.WebSocket.Reactive 消费者包 |
| <span id="obs6003">**OBS6003**</span> | 错误 | WebSocket 成员返回类型不受支持 |
| <span id="obs6004">**OBS6004**</span> | 错误 | 成员形态与特性不匹配（如方法上使用 `[WebSocketReceive]`） |
| <span id="obs6005">**OBS6005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.WebSocket.Reactive |
| <span id="obs6006">**OBS6006**</span> | 错误 | 不支持的形态或参数组合 |
| <span id="obs6008">**OBS6008**</span> | 错误 | WebSocket 源生成器发生意外内部错误 |

类别：`Observables.WebSocket`。

<span id="grpc-obs7001obs7009-obs7007"></span>

## gRPC（OBS7001–OBS7010、OBS7007）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs7001">**OBS7001**</span> | 警告 | gRPC 成员缺少边界特性 |
| <span id="obs7002">**OBS7002**</span> | 错误 | 未引用 Observables.Grpc.R3 / Observables.Grpc.Reactive 消费者包 |
| <span id="obs7003">**OBS7003**</span> | 错误 | gRPC 成员返回类型不受支持 |
| <span id="obs7004">**OBS7004**</span> | 错误 | 成员形态与边界特性不匹配 |
| <span id="obs7005">**OBS7005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.Grpc.Reactive |
| <span id="obs7006">**OBS7006**</span> | 错误 | 不支持的参数组合或选项 |
| <span id="obs7007">**OBS7007**</span> | 警告 | 空 `[Grpc]` 接口（分析器） |
| <span id="obs7008">**OBS7008**</span> | 错误 | gRPC 源生成器发生意外内部错误 |
| <span id="obs7009">**OBS7009**</span> | 错误 | 请求/响应类型不是 `string` 或 `Google.Protobuf.IMessage<T>` |
| <span id="obs7010">**OBS7010**</span> | 错误 | 同一成员声明了多个 gRPC 边界特性 |

类别：`Observables.Grpc`。

## Sse（OBS8001–OBS8006、OBS8007）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs8001">**OBS8001**</span> | 警告 | SSE 成员缺少 `[SseEvent]` 边界特性 |
| <span id="obs8002">**OBS8002**</span> | 错误 | 未引用 Observables.Sse.R3 / Observables.Sse.Reactive 消费者包 |
| <span id="obs8003">**OBS8003**</span> | 错误 | SSE 成员返回类型不受支持 |
| <span id="obs8004">**OBS8004**</span> | 错误 | 成员形态与特性不匹配（`[SseEvent]` 须用于属性） |
| <span id="obs8005">**OBS8005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.Sse.Reactive |
| <span id="obs8006">**OBS8006**</span> | 错误 | Sse 源生成器发生意外内部错误 |
| <span id="obs8007">**OBS8007**</span> | 警告 | 空 `[Sse]` 接口（分析器） |

类别：`Observables.Sse`。

## Nats（OBS9001–OBS9008、OBS9007）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs9001">**OBS9001**</span> | 警告 | Nats 成员缺少边界特性或 subject 模板非常量 |
| <span id="obs9002">**OBS9002**</span> | 错误 | 未引用 Observables.Nats.R3 / Observables.Nats.Reactive 消费者包 |
| <span id="obs9003">**OBS9003**</span> | 错误 | 不支持的返回类型 |
| <span id="obs9004">**OBS9004**</span> | 错误 | 成员形态与特性不匹配（如方法上使用 `[NatsSubscribe]`） |
| <span id="obs9005">**OBS9005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.Nats.Reactive |
| <span id="obs9006">**OBS9006**</span> | 错误 | 不支持的 subject 模板、多余参数或订阅占位符语法 |
| <span id="obs9007">**OBS9007**</span> | 警告 | 空 `[Nats]` 接口（分析器） |
| <span id="obs9008">**OBS9008**</span> | 错误 | Nats 源生成器发生意外内部错误 |

类别：`Observables.Nats`。

<span id="postgres-obs10001obs10008-obs10007"></span>

## Postgres（OBS10001–OBS10008、OBS10007）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs10001">**OBS10001**</span> | 警告 | Postgres 成员缺少 `[Listen]`/`[Notify]` 或通道名非常量 |
| <span id="obs10002">**OBS10002**</span> | 错误 | 未引用 Observables.Postgres.R3 / Observables.Postgres.Reactive 消费者包 |
| <span id="obs10003">**OBS10003**</span> | 错误 | 不支持的返回类型 |
| <span id="obs10004">**OBS10004**</span> | 错误 | 成员形态与特性不匹配（如方法上使用 `[Listen]`） |
| <span id="obs10005">**OBS10005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.Postgres.Reactive |
| <span id="obs10006">**OBS10006**</span> | 错误 | 不支持的通道名、`{param}` 占位符或 Notify 参数形态 |
| <span id="obs10007">**OBS10007**</span> | 警告 | 空 `[Postgres]` 接口（分析器） |
| <span id="obs10008">**OBS10008**</span> | 错误 | Postgres 源生成器发生意外内部错误 |

类别：`Observables.Postgres`。

<span id="redis-obs11001obs11008-obs11007"></span>

## Redis（OBS11001–OBS11008、OBS11007）

| ID | 级别 | 场景 |
|----|------|------|
| <span id="obs11001">**OBS11001**</span> | 警告 | Redis 成员缺少边界特性或 Channel 非常量 |
| <span id="obs11002">**OBS11002**</span> | 错误 | 未引用 Observables.Redis.R3 / Observables.Redis.Reactive 消费者包 |
| <span id="obs11003">**OBS11003**</span> | 错误 | 不支持的返回类型 |
| <span id="obs11004">**OBS11004**</span> | 错误 | 成员形态与特性不匹配（如方法上使用 `[RedisSubscribe]`） |
| <span id="obs11005">**OBS11005**</span> | 错误 | 使用 `IObservable<T>` 但未引用 Observables.Redis.Reactive |
| <span id="obs11006">**OBS11006**</span> | 错误 | Channel/模板违规（Subscribe `{param}`、Publish glob、参数形态等） |
| <span id="obs11007">**OBS11007**</span> | 警告 | 空 `[Redis]` 接口（分析器） |
| <span id="obs11008">**OBS11008**</span> | 错误 | Redis 源生成器发生意外内部错误 |

类别：`Observables.Redis`。
