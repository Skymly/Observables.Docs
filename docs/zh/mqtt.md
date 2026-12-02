# Mqtt

声明式 **MQTT 客户端**主题接口：编译期生成代理，将发布/订阅桥接为 R3 `Observable<T>` 或 `IObservable<T>`。

## 包

| 包 | 返回类型 |
|----|----------|
| `Observables.Mqtt.R3` | R3 `Observable<T>`；发布为 `Observable<Unit>` |
| `Observables.Mqtt.Reactive` | `IObservable<T>`、`IObservable<Unit>` |

两个反应式包依赖单独的中立运行时包 **Observables.Mqtt**。请为选定的反应式包搭配一个适配包。

| 适配包 | 对应的应用环境 |
|--------|----------------|
| `Observables.Mqtt.MQTTnet4` | MQTTnet 4.3.7.1207 或更新的 4.x 版本，支持 `netstandard2.0` |
| `Observables.Mqtt.MQTTnet5` | MQTTnet 5.2.0.1603 或更新的 5.x 版本，要求 .NET 8 或更高 |

从 1.0.0 起，MQTTnet 4 适配包进入维护模式，继续接受安全和正确性修复。后续 MQTT 5 专属功能将在 MQTTnet 5 适配包上开发。

## 从 0.4.x 升级

1. 按应用使用的 MQTTnet 主版本选适配包。适配包和反应式包使用相同的 Observables 版本。
2. 导入 `Observables.Mqtt.MQTTnet4` 或 `Observables.Mqtt.MQTTnet5`，把 `MqttNetTransport.Wrap(client)` 的返回值传给 `MqttService.For<T>()`、具名客户端的 `RegisterClient()` 以及直接调用的桥接方法。
3. 重新构建应用以生成代理。应用继续管理 MQTT 客户端的连接和释放。

下面的示例使用 MQTTnet 4 适配包。使用 MQTTnet 5 时，导入 `Observables.Mqtt.MQTTnet5`，移除 `MQTTnet.Client` 导入，并使用 `MqttClientFactory`。MQTT 线协议版本由应用的 MQTTnet 连接选项决定。

## 定义主题代理接口

```csharp
using Observables.Mqtt;
using MQTTnet;
using MQTTnet.Client;
using Observables.Mqtt.MQTTnet4;
using R3;

using var client = new MqttFactory().CreateMqttClient();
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

### 边界特性

| 特性 | 成员 | 对应客户端 API |
|------|------|----------------|
| `[MqttPublish]` | 方法 | `PublishAsync` → `Observable<Unit>`（冷流，单次完成） |
| `[MqttSubscribe]` | 属性 | `SubscribeAsync` + `MessageReceived` |

主题模板中的 `{parameter}` 与方法参数绑定（`MqttTopic.Format`）。`+` / `#` 通配符保留在模板字面量中。订阅须为**无参属性**；发布须为**方法**。

接口上的 `[Mqtt(clientName?)]` 可选指定 MQTT 客户端名称（默认去掉 leading `I` 的接口名）。省略时从接口名推断。

## 载荷序列化

生成代理优先使用 `MqttPayloadSerializers` 中的按类型注册，其余类型交给 `Current`。默认支持字节数组和 UTF-8 字符串，.NET 8 或更高版本上的复杂载荷使用 System.Text.Json。

对 DTO（JSON、Protobuf 等），注册**按类型**的 serializer（推荐）或替换全局 fallback：

```csharp
// 按类型（推荐）
MqttPayloadSerializers.Register<TemperatureReading>(myReadingSerializer);
// 或使用委托
MqttPayloadSerializers.Register<int>(
    payload => int.Parse(Encoding.UTF8.GetString(payload)),
    value => Encoding.UTF8.GetBytes(value.ToString()));

// 未注册类型的全局 fallback
MqttPayloadSerializers.Current = myFallbackSerializer;
```

### 源生成 JSON

在 .NET 8 或更高版本上，将载荷类型声明在 `JsonSerializerContext` 中，并在使用代理前注册对应的 `JsonTypeInfo<T>`。

```csharp
MqttPayloadSerializers.RegisterJson(TelemetryJsonContext.Default.TemperatureReading);
```

生成订阅和泛型载荷 API 共用该注册。关闭 JSON 反射后，未注册的 DTO 会报告缺少的类型。

## System.Reactive

返回类型改为 `IObservable<T>`，引用 `Observables.Mqtt.Reactive`；入口仍为 `MqttService.For<T>(MqttNetTransport.Wrap(client))`。

## 诊断

见 [诊断](diagnostics.md#obs5001)。

## 设计说明

见 Observables 仓库 [`docs/design/mqtt.md`](https://github.com/Skymly/Observables/blob/main/docs/design/mqtt.md)。
