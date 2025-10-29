#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间作为基础生成随机名称
    auto time_now = std::time(nullptr);
    std::string filename = "swap_output_" + std::to_string(time_now) + "_" + 
                          std::to_string(dis(gen)) + extension;
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& description = "") {
    // 首先执行交换
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Operation Result\n";
        file << "=====================\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value A: " << a << "\n";
        file << "Value B: " << b << "\n";
        file.close();
        
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例和测试函数
int main() {
    std::cout << "C++ Template Swap Function with File Output\n";
    std::cout << "===========================================\n";
    
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    saveSwapToFile(x, y, "Integer swap test");
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    saveSwapToFile(a, b, "Double swap test");
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwapToFile(str1, str2, "String swap test");
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl << std::endl;
    
    // 演示仅交换不保存到文件
    int p = 100, q = 200;
    std::cout << "Only swap without saving - p: " << p << ", q: " << q << std::endl;
    swapValues(p, q);
    std::cout << "After swap - p: " << p << ", q: " << q << std::endl;
    
    return 0;
}