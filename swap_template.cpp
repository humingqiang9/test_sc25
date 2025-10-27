#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::time_t now = std::time(nullptr);
    char time_str[20];
    std::strftime(time_str, sizeof(time_str), "%Y%m%d_%H%M%S", std::localtime(&now));
    
    return "swap_data_" + std::string(time_str) + "_" + std::to_string(dis(gen)) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swapped_values(T& a, T& b, const std::string& prefix = "") {
    // 先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swapped Values:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        if (!prefix.empty()) {
            file << "Prefix: " << prefix << "\n";
        }
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 重载版本：不修改原值，仅保存到文件
template<typename T>
void save_values_to_random_file(T a, T b, const std::string& description = "") {
    std::string filename = generate_random_filename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Original Values:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        
        // 交换并保存
        swap_values(a, b);
        file << "\nSwapped Values:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        
        file.close();
        std::cout << "Original and swapped values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例：整数交换
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    save_swapped_values(x, y, "Integer swap example");
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例：浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    save_values_to_random_file(a, b, "Float values before and after swap");
    std::cout << "Original values unchanged - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 示例：字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    save_swapped_values(str1, str2, "String swap example");
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}