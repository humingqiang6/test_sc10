import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

// 使用协程发起实际网络请求的函数
suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        // 创建HttpClient实例
        val client = HttpClient.newHttpClient()
        
        // 创建HTTP请求 (使用一个公共API作为示例)
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/get"))
            .timeout(Duration.ofSeconds(10))
            .header("Accept", "application/json")
            .GET()
            .build()
        
        // 发起异步请求
        val response = client.sendAsync(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            .await() // 等待响应完成
        
        response.body() // 返回响应体
    } catch (e: Exception) {
        // 如果网络请求失败，返回错误信息
        """{"error": "${e.message}", "timestamp": "${System.currentTimeMillis()}"}"""
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(10) {
        sb.append(('a'..'z').random())
    }
    return "${sb.toString()}.kt"
}

// 将数据保存到随机命名的.kt文件
fun saveDataToRandomFile(data: String): String {
    val randomFileName = generateRandomFileName()
    val file = File("/workspace/$randomFileName")
    
    file.writeText(
        """
        // Generated file with network response data
        // File created at: ${System.currentTimeMillis()}
        
        object NetworkResponse {
            const val RESPONSE_DATA = \"\"\"
            $data
            \"\"\"
            
            fun printResponse() {
                println("Network Response Data:")
                println(RESPONSE_DATA)
            }
        }
        """.trimIndent()
    )
    
    println("Data saved to: ${file.absolutePath}")
    return file.absolutePath
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        // 发起网络请求
        val response = makeNetworkRequest()
        
        println("网络请求成功，响应数据:")
        println(response)
        
        // 保存到随机命名的.kt文件
        val filePath = saveDataToRandomFile(response)
        
        println("数据已保存到文件: $filePath")
        
        // 验证文件是否创建成功
        val createdFile = File(filePath)
        if (createdFile.exists()) {
            println("✓ 随机命名的.kt文件创建成功")
            println("文件大小: ${createdFile.length()} 字节")
        } else {
            println("✗ 文件创建失败")
        }
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}