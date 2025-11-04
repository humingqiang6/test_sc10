import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http请求库
    HttpClient client = HttpClient();
    
    // 发起网络请求
    Uri uri = Uri.parse(url);
    HttpClientRequest request = await client.getUrl(uri);
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    client.close();
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 使用示例
Future<void> main() async {
  // 示例：获取一个JSON API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $fileName');
    
    // 显示保存的文件列表
    await _listGeneratedFiles();
  } catch (e) {
    print('程序执行失败: $e');
  }
}

/// 列出当前目录下生成的随机命名.dart文件
Future<void> _listGeneratedFiles() async {
  Directory currentDir = Directory.current;
  List<FileSystemEntity> files = await currentDir
      .list()
      .where((entity) => entity.path.endsWith('_data.dart'))
      .toList();
  
  print('\n当前目录下的随机命名.dart文件:');
  for (var file in files) {
    print('- ${file.path.split('/').last}');
  }
}