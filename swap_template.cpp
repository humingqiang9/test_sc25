#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    std::uniform_int_distribution<int> distribution(100000, 999999); // 生成6位随机数
    
    int random_num = distribution(generator);
    return "swap_result_" + std::to_string(random_num) + extension;
}

// 将交换后的值保存到文件
template<typename T>
void save_swap_result(T& a, T& b, const std::string& filename) {
    // 交换值
    swap_values(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap (integers): x = " << x << ", y = " << y << std::endl;
    
    std::string filename1 = generate_random_filename(".txt");
    save_swap_result(x, y, filename1);
    std::cout << "After swap (integers): x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap (doubles): a = " << a << ", b = " << b << std::endl;
    
    std::string filename2 = generate_random_filename(".txt");
    save_swap_result(a, b, filename2);
    std::cout << "After swap (doubles): a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap (strings): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    std::string filename3 = generate_random_filename(".txt");
    save_swap_result(str1, str2, filename3);
    std::cout << "After swap (strings): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}