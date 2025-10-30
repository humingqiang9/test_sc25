import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:async';

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  HttpClientRequest? request;
  
  try {
    // 创建HTTP客户端
    final client = HttpClient();
    
    // 发起GET请求，设置超时
    request = await client.getUrl(Uri.parse(url));
    // 添加用户代理头以避免被阻止
    request.headers.add('User-Agent', 'Dart Network Data Fetcher');
    final response = await request.close().timeout(Duration(seconds: 15));
    
    // 检查响应状态
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final filePath = '/workspace/$randomFileName';
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    // 关闭HTTP客户端
    client.close();
    
    print('网络数据已成功保存到: $filePath');
    return filePath;
  } on TimeoutException {
    print('请求超时');
    rethrow;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  } finally {
    // 确保请求被正确关闭（如果需要）
    // request?.httpClientResponse?.close(); // 此行已删除，因为访问方式不正确
  }
}

/// 使用示例
void main() async {
  try {
    // 示例：获取一个公开API的数据
    final filePath = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('文件保存路径: $filePath');
  } catch (e) {
    print('执行失败: $e');
  }
}