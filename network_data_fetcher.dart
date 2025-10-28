import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    var response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 获取响应数据
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据写入随机命名的.dart文件
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到文件: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('无法获取数据，HTTP状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成10位随机字符串
  for (int i = 0; i < 10; i++) {
    // 生成随机字母或数字
    int codeUnit;
    int type = random.nextInt(3);
    
    if (type == 0) {
      // 小写字母
      codeUnit = random.nextInt(26) + 97; // a-z
    } else if (type == 1) {
      // 大写字母
      codeUnit = random.nextInt(26) + 65; // A-Z
    } else {
      // 数字
      codeUnit = random.nextInt(10) + 48; // 0-9
    }
    
    randomString += String.fromCharCode(codeUnit);
  }
  
  return '/workspace/${randomString}.dart';
}

/// 使用示例
void main() async {
  try {
    // 示例：获取一个公开API的数据
    String fileName = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('文件保存成功: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}