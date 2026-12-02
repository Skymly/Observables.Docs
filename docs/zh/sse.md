# Sse（Server-Sent Events）

声明式 **Server-Sent Events**（`text/event-stream`）接口：编译期生成代理，将每个命名事件桥接为按事件名过滤、自动反序列化负载的 R3 `Observable<T>` 或 `IObservable<T>`。

## 包

| 包 | 返回类型 |
|----|----------|
| `Observables.Sse.R3` | R3 `Observable<T>` |
| `Observables.Sse.Reactive` | `IObservable<T>` |

两包均含后端中立的 **Observables.Sse** 运行时（`SseService`、`SseConnection`）及对应 Roslyn 分析器。`SseObservable` 这层 R3 桥接只随 `.R3` 包发布；`.Reactive` 包装的是它自己的 System.Reactive 适配器。

SSE 域已实现并通过校验，自 **`0.1.0-preview7`** 起发布（与其它域相同）。应用侧还需引用 **R3** 或 **System.Reactive**。运行时仅使用 BCL **`System.Net.Http.HttpClient`**，无第三方 SSE 库依赖。

## 定义 SSE 代理

```csharp
using Observables.Sse;
using R3;

using var httpClient = new HttpClient();
var connection = new SseConnection(httpClient, new Uri("https://feed.example.com/stream"));
var feed = SseService.For<IPriceFeed>(connection);

using var sub = feed.Prices.Subscribe(tick => Console.WriteLine(tick));
Console.ReadLine();

[Sse]
public interface IPriceFeed
{
    [SseEvent("price")]
    Observable<string> Prices { get; }

    [SseEvent("trade")]
    Observable<string> Trades { get; }

    [SseEvent]
    Observable<string> Heartbeats { get; } // 默认 message 事件
}
```

### 边界属性

| 属性 | 成员 | 行为 |
|------|------|------|
| `[SseEvent("name")]` | 属性 | 按 `event: name` 过滤，反序列化 `data:` 负载 |
| `[SseEvent]` | 属性 | 映射默认 `message` 事件 |

**成员须为只读属性**，返回 `Observable<T>`（R3）或 `IObservable<T>`（System.Reactive）。`string` 负载原样透传；其它 `T` 用 **`System.Text.Json`** 反序列化（net8+）。多行 `data:` 字段以 `\n` 连接，注释行（`:`）按 SSE 规范忽略。

请在构造 `SseConnection` **之前**，在 `HttpClient` 上配置基址、默认请求头与 handler。

接口上的 `[Sse(endpointName?)]` 可选指定端点名称（默认去掉 leading `I` 的接口名）。省略时从接口名推断。

## 断线重连、续传和连接共享

使用两个参数构造 `SseConnection` 时，每个订阅独立发起 HTTP 请求，流正常结束时订阅完成。要在断线后继续接收，在构造连接时传入 `SseConnectionOptions`。两个后端使用相同的选项。

```csharp
using var httpClient = new HttpClient();
var connection = new SseConnection(
    httpClient,
    new Uri("https://feed.example.com/stream"),
    new SseConnectionOptions
    {
        AutoReconnect = true,
        ShareConnection = true,
        RequestHeaders = new Dictionary<string, string> { ["X-Region"] = "east" },
    });

var feed = SseService.For<IPriceFeed>(connection);
using var prices = feed.Prices.Subscribe(Console.WriteLine);
using var trades = feed.Trades.Subscribe(Console.WriteLine);
Console.ReadLine();
```

- **重连。** 遇到流结束或网络中断，客户端先等待 `ReconnectDelay`（默认 3 秒），再发起请求。连续中断时等待时间逐次翻倍，上限为 `MaxReconnectDelay`（默认 30 秒）。服务端可用 `retry: 1500` 将基准延迟设为 1500 毫秒。收到事件后，等待时间恢复为基准延迟。
- **续传。** 以空行结束的完整事件块可用 `id: 42` 设置续传位置，即使该块仅含 ID。下次请求携带 `Last-Event-ID: 42`，保留历史事件的服务端可从该位置继续发送。空的 `id:` 清除续传位置，未结束的事件块保留此前的位置。
- **结束。** HTTP 204 正常结束订阅。HTTP 错误响应或错误的内容类型会向订阅者报告错误。独立订阅释放后，等待中的重试随之取消。
- **共享。** 开启 `ShareConnection` 后，同一 `SseConnection` 实例上的并发订阅共用一条 HTTP 流和同一个续传位置。每个订阅从加入时开始接收相应事件。释放 `prices` 后，`trades` 继续接收。最后一个订阅释放后，共享流关闭，等待中的重试也随之取消。

构造连接时会复制 `RequestHeaders`，首个请求和重连请求都会带上这些请求头。`Accept` 和 `Last-Event-ID` 由 SSE 运行时填写。

## System.Reactive

使用 `IObservable<T>` 返回类型与 `Observables.Sse.Reactive`；入口仍为 `SseService.For<T>(connection)`。

## 诊断

见 [诊断](diagnostics.md#obs8001)。

## 设计说明

实现细节见 Observables 仓库：[`docs/design/sse.md`](https://github.com/Skymly/Observables/blob/main/docs/design/sse.md)。
