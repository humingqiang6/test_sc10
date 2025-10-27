import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

/**
 * 示例：使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中
 */
suspend fun performNetworkRequestAndSaveToFile() {
    val client = HttpClient {
        expectSuccess = true
    }

    try {
        // 发起网络请求
        println("发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/json")
        val responseBody = response.bodyAsText()
        
        println("请求成功，响应内容长度: ${responseBody.length} 字符")
        
        // 生成随机文件名
        val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
        val file = File("src/main/kotlin/$randomFileName")
        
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
        """.trimIndent())
        
        println("响应已保存到文件: $randomFileName")
        
        // 验证文件是否创建成功
        if(file.exists()) {
            println("文件创建成功，大小: ${file.length()} 字节")
        }
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}

fun main() = runBlocking {
    performNetworkRequestAndSaveToFile()
}