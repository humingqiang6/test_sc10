# Kotlin协程网络请求示例

本项目演示如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 文件说明

- `network_request_demo.kt`: 主要的Kotlin示例代码，展示如何使用协程发起网络请求
- `kotlin-coroutine-network/`: Gradle项目结构

## 如何运行

要运行此示例，您需要:

1. 安装Kotlin和相关依赖
2. 使用以下命令编译并运行:

```bash
kotlinc network_request_demo.kt -include-runtime -d network_request_demo.jar
java -jar network_request_demo.jar
```

或者在Gradle项目中运行:

```bash
cd kotlin-coroutine-network
./gradlew run
```

## 代码功能

1. 使用Kotlin协程发起HTTP请求到 `https://httpbin.org/json`
2. 获取响应内容
3. 生成随机文件名（格式：RandomFile_[UUID].kt）
4. 将响应内容保存到随机命名的.kt文件中
5. 验证文件创建成功

## 依赖说明

该示例使用了以下依赖：
- `kotlinx-coroutines-core`: 提供协程支持
- Java标准库中的HttpClient: 发起HTTP请求

## 输出示例

运行后将创建一个随机命名的.kt文件，其中包含网络请求的响应内容。