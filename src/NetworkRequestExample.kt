import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的协程函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 模拟返回的网络数据
        "{'status': 'success', 'data': 'Sample network response data'}"
    }
}

// 保存数据到随机命名的文件
fun saveDataToFile(data: String): String {
    val randomFileName = "output_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    file.writeText(data)
    println("数据已保存到文件: $randomFileName")
    return randomFileName
}

// 主函数演示协程网络请求
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val networkData = withContext(Dispatchers.IO) {
            fetchDataFromNetwork()
        }
        
        println("收到网络响应: $networkData")
        
        // 保存响应数据到随机命名的.kt文件
        val fileName = saveDataToFile(networkData)
        println("文件创建完成: $fileName")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}