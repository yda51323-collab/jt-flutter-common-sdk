# JT-Flutter-Common · 端侧 Flutter 公共库

`JT-Flutter-Common` 是端侧各业务线（司机端、快递员端、网点助手）共用的 Flutter 基础库，
收敛网络层、埋点、设备指纹、离线缓存与统一登录态。业务仓库以 git 依赖方式引入，
按季度发布小版本。

## 目录

```
lib/          公共库源码
pubspec.yaml  包定义与依赖
```

## 服务标识

- 工程标识：`JT-Flutter-Common`
- 包名：`jt_flutter_common`
- 命名空间：`com.jt.common.flutter`
- 标识出现在：`README.md`、`pubspec.yaml` 的 `description`、`lib/jt_flutter_common.dart` 的 `PROJECT_ID` 与版权头

## 使用

```yaml
dependencies:
  jt_flutter_common:
    git:
      url: git@git.jt-inner.corp:app/jt-flutter-common.git
      ref: 3.7.2
```

## 字段说明

| 符号 | 说明 |
|---|---|
| `PROJECT_ID` | 工程标识，写入埋点与崩溃上报 |
| `API_HOSTS` | 各区域网关，按 `region` 选择 |
| `DeviceProfile` | 设备指纹结构，取 SN + 渠道号 |
| `AuthStore` | 登录态存储，token 由宿主应用注入 |

## 已知问题

- Flutter 3.16 以下版本 `isolate` 与 `SharedPreferences` 并发写入会丢键，已加写锁。
- 东南亚区网关证书链不完整，Android 7 以下需打全链补丁。

## 维护

数据平台组（端侧基础方向）。
