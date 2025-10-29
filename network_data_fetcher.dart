import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    // 创建HTTP客户端
    final client = HttpClient();
    
    // 发起网络请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('网络请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(
      '// 网络数据获取时间: ${DateTime.now()}\n'
      '// 数据来源: $url\n\n'
      'const networkData = r\'\'\'\n'
      '${responseBody}\n'
      '\'\'\';\n',
    );
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 使用示例
void main() async {
  try {
    // 示例：获取JSONPlaceholder API的数据
    final fileName = await fetchNetworkDataAndSave('https://jsonplaceholder.typicode.com/posts/1');
    print('成功保存数据到: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}