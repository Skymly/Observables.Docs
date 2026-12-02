# Mqtt

Declarative **MQTT client** topic interfaces with compile-time proxy generation. Publish and subscribe boundaries map to R3 `Observable<T>` or `IObservable<T>`.

## Packages

| Package | Return types |
|---------|----------------|
| `Observables.Mqtt.R3` | R3 `Observable<T>`; publish → `Observable<Unit>` |
| `Observables.Mqtt.Reactive` | `IObservable<T>`, `IObservable<Unit>` |

Both reactive packages depend on the shared runtime package, **Observables.Mqtt**. Install one adapter alongside your reactive package.

| Adapter | Install when your application uses |
|---------|------------------------------------|
| `Observables.Mqtt.MQTTnet4` | MQTTnet 4.3.7.1207 or later in the 4.x line, including `netstandard2.0` applications |
| `Observables.Mqtt.MQTTnet5` | MQTTnet 5.2.0.1603 or later in the 5.x line, on .NET 8 or later |

From 1.0.0, the MQTTnet 4 adapter is in maintenance mode. It continues to receive security and correctness fixes. Future MQTT 5-specific features will target the MQTTnet 5 adapter.

## Upgrade from 0.4.x

1. Choose the adapter for the version of MQTTnet that your application uses. Match the Observables versions of the adapter and the reactive package.
2. Import the adapter namespace, either `Observables.Mqtt.MQTTnet4` or `Observables.Mqtt.MQTTnet5`. Pass `MqttNetTransport.Wrap(client)` to `MqttService.For<T>()`, to `RegisterClient()` for named clients, and to any direct bridge calls.
3. Rebuild the application to regenerate the proxy. The application still controls client connection and disposal.

The example uses the MQTTnet 4 adapter. For MQTTnet 5, import `Observables.Mqtt.MQTTnet5`, remove the `MQTTnet.Client` import, and use `MqttClientFactory`. Your MQTTnet connection options select the MQTT wire protocol version.

## Define a topic proxy

```csharp
using Observables.Mqtt;
using MQTTnet;
using MQTTnet.Client;
using Observables.Mqtt.MQTTnet4;
using R3;

var factory = new MqttFactory();
using var client = factory.CreateMqttClient();
await client.ConnectAsync(
    new MqttClientOptionsBuilder()
        .WithTcpServer("broker.example.com", 1883)
        .Build());

var topics = MqttService.For<ISensorTopics>(MqttNetTransport.Wrap(client));

using var sub = topics.Temperature.Subscribe(t => Console.WriteLine(t));
await topics.Restart("device-42").FirstAsync();

[Mqtt]
public interface ISensorTopics
{
    [MqttSubscribe("sensors/+/temperature")]
    Observable<double> Temperature { get; }

    [MqttPublish("commands/{deviceId}/restart")]
    Observable<Unit> Restart(string deviceId);
}
```

### Boundary attributes

| Attribute | Member | MQTT client API |
|-----------|--------|-----------------|
| `[MqttPublish]` | Method | `PublishAsync` → `Observable<Unit>` (cold, single completion) |
| `[MqttSubscribe]` | Property | `SubscribeAsync` + `MessageReceived` |

Topic templates use `{parameter}` placeholders bound to method parameters (`MqttTopic.Format`). MQTT `+` and `#` wildcards stay in the template literal. Subscribe members must be **parameterless properties**; publish members are **methods**.

`[Mqtt(clientName?)]` on the interface optionally selects the MQTT client name (defaults to the interface name without the leading `I`). When omitted, the client name is inferred from the interface.

## Payload serialization

Generated proxies deserialize payloads through the per-type registrations in `MqttPayloadSerializers`, then use `Current` for remaining types. The default passes through bytes and UTF-8 strings, and uses System.Text.Json on .NET 8 or later for complex payloads.

For DTO types (JSON, Protobuf, etc.), register a **typed** serializer (preferred) or replace the global fallback:

```csharp
// Per-type (recommended)
MqttPayloadSerializers.Register<TemperatureReading>(myReadingSerializer);
// or with delegates
MqttPayloadSerializers.Register<int>(
    payload => int.Parse(Encoding.UTF8.GetString(payload)),
    value => Encoding.UTF8.GetBytes(value.ToString()));

// Global fallback for unregistered types
MqttPayloadSerializers.Current = myFallbackSerializer;
```

### Source-generated JSON

On .NET 8 or later, declare the payload type in a `JsonSerializerContext` and register its `JsonTypeInfo<T>` before using the proxy.

```csharp
MqttPayloadSerializers.RegisterJson(TelemetryJsonContext.Default.TemperatureReading);
```

The registration applies to generated subscriptions and the typed payload APIs. When JSON reflection is disabled, unregistered DTOs raise an error that identifies the missing registration.

## System.Reactive

Use `IObservable<T>` return types and `Observables.Mqtt.Reactive`; entry point remains `MqttService.For<T>(MqttNetTransport.Wrap(client))`.

## Diagnostics

See [Diagnostics](diagnostics.md#obs5001).

## Design notes

Implementation details are documented in the Observables repo: [`docs/design/mqtt.md`](https://github.com/Skymly/Observables/blob/main/docs/design/mqtt.md).
