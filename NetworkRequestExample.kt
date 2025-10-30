import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.util.*

// 真实的网络请求函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI("https://httpbin.org/get"))  // 使用一个测试API
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            "网络请求成功: ${response.body()}"
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
}

// 保存内容到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomFileName = "RequestResult_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("内容已保存到: ${file.absolutePath}")
}

fun main() = runBlocking {
    println("开始网络请求...")
    
    try {
        val result = performNetworkRequest()
        println("网络请求完成，结果: $result")
        
        // 创建保存的内容
        val fileContent = """|
            |// 网络请求结果
            |fun getNetworkResult(): String {
            |    return "$result"
            |}
            |
            |fun main() {
            |    println("网络请求结果: ${'$'}{getNetworkResult()}")
            |}
            |""".trimMargin()
        
        // 保存到随机命名的.kt文件
        saveToRandomKtFile(fileContent)
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
}