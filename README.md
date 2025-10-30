# Dart网络数据获取程序

此程序演示了如何使用Dart语言编写异步函数来获取网络数据并将其保存到随机命名的.dart文件中。

## 功能特点

- 使用`HttpClient`进行网络请求
- 异步处理网络数据获取
- 设置超时机制防止程序挂起
- 生成随机文件名保存数据
- 包含错误处理和状态码检查
- 添加用户代理头以避免请求被阻止

## 使用方法

```bash
dart network_data_fetcher.dart
```

程序会从`https://httpbin.org/json`获取数据并保存到随机命名的.dart文件中，例如`data_430750.dart`。

## 代码说明

- `fetchAndSaveNetworkData`函数是主要的异步函数，负责网络请求和文件保存
- 使用`Random`类生成随机文件名
- 使用`Duration(seconds: 15)`设置15秒超时
- 包含完整的错误处理机制