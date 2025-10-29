import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": ${kotlin.random.Random.nextInt(1000)}
            }
        }
        """.trimIndent()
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
        object NetworkResponse {
            const val RESPONSE_DATA = \"\"\"
            $data
            \"\"\"
        }
        """.trimIndent()
    )
    
    println("Data saved to: $file.absolutePath")
    return file.absolutePath
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        // 发起网络请求
        val response = fetchData()
        
        println("网络请求成功，响应数据:")
        println(response)
        
        // 保存到随机命名的.kt文件
        val filePath = saveDataToRandomFile(response)
        
        println("数据已保存到文件: $filePath")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}