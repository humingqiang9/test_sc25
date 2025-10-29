import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
/// 
/// [url] - 要获取数据的网络地址
/// [directory] - 保存文件的目录路径，默认为当前工作目录
/// 返回生成的文件名
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    // 导入http包获取网络数据
    HttpClient client = HttpClient();
    Uri uri = Uri.parse(url);
    
    HttpClientRequest request = await client.getUrl(uri);
    HttpClientResponse response = await request.close();
    
    // 读取响应内容
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $filePath');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  // 生成8位随机字符
  for (int i = 0; i < 8; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

/// 示例使用
void main() async {
  // 示例：获取一个公开API的数据并保存
  try {
    // 使用一个简单的HTTP测试API
    String fileName = await fetchAndSaveNetworkData(
      'https://httpbin.org/json',
      directory: '/workspace'
    );
    print('成功创建文件: $fileName.dart');
  } catch (e) {
    print('执行失败: $e');
  }
}