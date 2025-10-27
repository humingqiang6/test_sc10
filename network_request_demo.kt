import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

/**
 * 示例：使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中
 */
suspend fun performNetworkRequestAndSaveToFile() {
    try {
        // 创建HTTP客户端
        val client = HttpClient.newHttpClient()
        
        // 创建HTTP请求
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/json"))
            .timeout(Duration.ofSeconds(10))
            .header("Accept", "application/json")
            .GET()
            .build()
        
        println("发起网络请求...")
        
        // 在协程中执行网络请求
        val responseBody = withContext(Dispatchers.IO) {
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            response.body()
        }
        
        println("请求成功，响应内容长度: ${responseBody.length} 字符")
        
        // 生成随机文件名
        val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应内容保存到随机命名的.kt文件中
        file.writeText("""
            /*
             * 随机生成的Kotlin文件
             * 生成时间: ${java.time.LocalDateTime.now()}
             * 网络请求响应内容:
             */
            
            val networkResponse = \"\"\"$responseBody\"\"\"
            
            fun printResponse() {
                println("网络响应内容:")
                println(networkResponse)
            }
            
            fun main() {
                printResponse()
            }
        """.trimIndent())
        
        println("响应已保存到文件: $randomFileName")
        
        // 验证文件是否创建成功
        if(file.exists()) {
            println("文件创建成功，大小: ${file.length()} 字节")
        }
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        e.printStackTrace()
    }
}

fun main() = runBlocking {
    performNetworkRequestAndSaveToFile()
}