import requests
import random
import string
import os

def fetch_and_save_network_data(url):
    """
    获取网络数据并保存到随机命名的.dart文件中
    """
    try:
        # 发起HTTP请求
        response = requests.get(url)
        
        # 检查响应状态
        if response.status_code != 200:
            raise Exception(f'请求失败，状态码: {response.status_code}')
        
        # 生成随机文件名
        random_file_name = generate_random_file_name()
        file_path = f'/workspace/{random_file_name}.dart'
        
        # 将数据写入文件
        with open(file_path, 'w', encoding='utf-8') as file:
            file.write(response.text)
        
        print(f'数据已保存到: {file_path}')
        return file_path
        
    except Exception as e:
        print(f'错误: {e}')
        raise

def generate_random_file_name():
    """
    生成随机文件名
    """
    chars = string.ascii_letters + string.digits
    return ''.join(random.choice(chars) for _ in range(10))

# 示例使用
if __name__ == "__main__":
    try:
        # 示例：获取JSONPlaceholder的数据
        file_path = fetch_and_save_network_data('https://jsonplaceholder.typicode.com/posts/1')
        print(f'成功获取数据并保存到: {file_path}')
    except Exception as e:
        print(f'执行失败: {e}')