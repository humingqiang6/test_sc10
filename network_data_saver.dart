import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http包来发送网络请求
    // 注意：在实际使用时，您需要在pubspec.yaml中添加 http: ^0.13.5 依赖
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    // 读取响应数据
    var responseBody = await response.transform(utf8.decoder).join();
    httpClient.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用dart:io的HttpClient实现的异步函数（不依赖外部包）
Future<String> fetchAndSaveNetworkDataWithHttpClient(String url) async {
  try {
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      httpClient.close();
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    // 读取响应数据
    var responseBody = await response.transform(utf8.decoder).join();
    httpClient.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字母数字字符串
  for (int i = 0; i < 8; i++) {
    int randomChar = random.nextInt(36); // 0-9, a-z
    if (randomChar < 10) {
      randomString += String.fromCharCode('0'.codeUnitAt(0) + randomChar);
    } else {
      randomString += String.fromCharCode('a'.codeUnitAt(0) + randomChar - 10);
    }
  }
  
  return '${randomString}_data.dart';
}

/// 示例使用函数
Future<void> main() async {
  // 示例：获取JSONPlaceholder API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkDataWithHttpClient(url);
    print('成功获取网络数据并保存到文件: $fileName');
  } catch (e) {
    print('获取数据失败: $e');
  }
}