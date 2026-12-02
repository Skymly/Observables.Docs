# Sse (Server-Sent Events)

Declarative **Server-Sent Events** (`text/event-stream`) interfaces with compile-time proxy generation. Each named event boundary maps to an R3 `Observable<T>` or `IObservable<T>` that filters by event name and deserializes the payload.

## Packages

| Package | Return types |
|---------|----------------|
| `Observables.Sse.R3` | R3 `Observable<T>` |
| `Observables.Sse.Reactive` | `IObservable<T>` |

Both include the backend-neutral **Observables.Sse** runtime (`SseService`, `SseConnection`) and the matching Roslyn analyzer. The `SseObservable` R3 bridges ship only in the `.R3` package; the `.Reactive` package carries its System.Reactive adapter instead.

The SSE domain is implemented and validated; it ships from **`0.1.0-preview7`** (same model as the other domains). Also reference **R3** or **System.Reactive** in your app. The runtime uses BCL **`System.Net.Http.HttpClient`** only — no third-party SSE library.

## Define an SSE proxy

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
    Observable<string> Heartbeats { get; } // default "message" event
}
```

### Boundary attribute

| Attribute | Member | Behavior |
|-----------|--------|----------|
| `[SseEvent("name")]` | Property | Filters the stream by `event: name`, deserializes `data:` payloads |
| `[SseEvent]` | Property | Maps to the default `message` event |

**Members must be read-only properties** returning `Observable<T>` (R3) or `IObservable<T>` (System.Reactive). `string` payloads pass through verbatim; any other `T` is deserialized with **`System.Text.Json`** (net8+). Multi-line `data:` fields are joined with `\n` and comment lines (`:`) are ignored per the SSE specification.

Configure base address, default headers, and handlers on the `HttpClient` **before** constructing the `SseConnection`.

`[Sse(endpointName?)]` on the interface optionally selects the endpoint name (defaults to the interface name without the leading `I`). When omitted, the endpoint name is inferred from the interface.

## Recovery, resume and connection sharing

The two-argument `SseConnection` constructor opens a separate HTTP stream for every subscription. A clean end of stream completes that subscription. To keep reading after a disconnect, pass `SseConnectionOptions` when you construct the connection. Both backends use the same options.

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

- **Reconnect.** An end of stream or a network interruption starts another request after `ReconnectDelay` (3 seconds by default). Consecutive interruptions double the delay up to `MaxReconnectDelay` (30 seconds by default). A server line such as `retry: 1500` supplies a new base delay in milliseconds. Receiving an event resets the backoff to the base delay.
- **Resume.** A complete block ending in a blank line can set the cursor with `id: 42`, even if it contains no data. The next request carries `Last-Event-ID: 42`, allowing a server that retains events to continue from that position. An empty `id:` clears the cursor. An unfinished block leaves the previous cursor in place.
- **Stop.** HTTP 204 completes the subscription. An HTTP error response or an invalid content type reports an error. Disposing an independent subscription cancels its pending retry.
- **Share.** With `ShareConnection = true`, simultaneous subscribers on the same `SseConnection` instance share one HTTP stream and one resume cursor. Each subscriber receives matching events from the time it joins. Disposing `prices` leaves `trades` listening. Disposing the last subscription closes the shared stream and cancels any pending retry.

The connection copies `RequestHeaders` at construction and sends them with the initial request and reconnects. The SSE runtime supplies `Accept` and `Last-Event-ID`.

## System.Reactive

Use `IObservable<T>` return types and `Observables.Sse.Reactive`; entry point remains `SseService.For<T>(connection)`.

## Diagnostics

See [Diagnostics](diagnostics.md#obs8001).

## Design notes

Implementation details are documented in the Observables repo: [`docs/design/sse.md`](https://github.com/Skymly/Observables/blob/main/docs/design/sse.md).
