import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// 
/// 此函数获取指定URL的数据，然后将其保存到一个随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http包需要在pubspec.yaml中添加依赖
    // 这里使用dart:io中的HttpClient
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 使用http包的版本（需要在pubspec.yaml中添加http依赖）
/// 
/// 要使用此版本，需要在项目中添加: http: ^0.13.5 依赖
/// 
/// 示例:
/// ```yaml
/// dependencies:
///   http: ^0.13.5
/// ```
Future<String> fetchAndSaveNetworkDataWithHttpPackage(String url) async {
  // 注意：要使用此版本，您需要先添加http包依赖
  // import 'package:http/http.dart' as http;
  
  try {
    // final response = await http.get(Uri.parse(url));
    // 
    // if (response.statusCode != 200) {
    //   throw Exception('HTTP request failed with status: ${response.statusCode}');
    // }
    // 
    // final responseBody = response.body;
    
    // 为了演示，这里暂时使用HttpClient方法
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  
  // 生成10个字符的随机字符串
  String randomString = '';
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}_data.dart';
}

/// 主函数演示用法
void main() async {
  // 示例：获取一个公共API的数据并保存
  try {
    // 使用JSONPlaceholder作为示例API
    final fileName = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('完成！数据已保存到: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}