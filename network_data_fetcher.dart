import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 网络数据获取器
class NetworkDataFetcher {
  /// 异步获取网络数据并保存到随机命名的.dart文件中
  static Future<String> fetchAndSaveData(String url) async {
    try {
      // 创建HTTP客户端
      final client = HttpClient();
      
      // 发起GET请求
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close();
      
      // 读取响应数据
      final responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      final randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      final file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $randomFileName');
      
      // 关闭HTTP客户端
      client.close();
      
      return randomFileName;
    } catch (e) {
      print('获取或保存数据时发生错误: $e');
      rethrow;
    }
  }
  
  /// 生成随机.dart文件名
  static String _generateRandomFileName() {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    
    // 生成10位随机字符作为文件名
    String randomString = '';
    for (int i = 0; i < 10; i++) {
      randomString += chars[random.nextInt(chars.length)];
    }
    
    return '/workspace/${randomString}.dart';
  }
}

/// 使用示例
void main() async {
  try {
    // 使用示例URL获取数据（这里使用一个示例API）
    final fileName = await NetworkDataFetcher.fetchAndSaveData('https://jsonplaceholder.typicode.com/posts/1');
    print('完成！数据已保存到文件: $fileName');
  } catch (e) {
    print('主函数执行失败: $e');
  }
}