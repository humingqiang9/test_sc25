#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <algorithm>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string filename = "random_";
    for (int i = 0; i < 8; ++i) {
        filename += charset[dis(gen)];
    }
    filename += extension;
    
    return filename;
}

int main() {
    // 示例：交换不同类型的变量
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;
    
    double a = 3.14, b = 2.71;
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    swap(a, b);
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;
    
    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 将模板函数的源代码保存到随机命名的文件中
    std::string randomFileName = generateRandomFileName(".cpp");
    std::ofstream outFile(randomFileName);
    
    if (outFile.is_open()) {
        outFile << "#include <iostream>\n";
        outFile << "#include <fstream>\n";
        outFile << "#include <string>\n";
        outFile << "#include <random>\n";
        outFile << "#include <algorithm>\n\n";
        
        outFile << "// 模板函数：交换两个变量的值\n";
        outFile << "template<typename T>\n";
        outFile << "void swap(T& a, T& b) {\n";
        outFile << "    T temp = a;\n";
        outFile << "    a = b;\n";
        outFile << "    b = temp;\n";
        outFile << "}\n\n";
        
        outFile << "int main() {\n";
        outFile << "    // 示例：交换两个整数\n";
        outFile << "    int x = 5, y = 10;\n";
        outFile << "    std::cout << \"交换前: x = \" << x << \", y = \" << y << std::endl;\n";
        outFile << "    swap(x, y);\n";
        outFile << "    std::cout << \"交换后: x = \" << x << \", y = \" << y << std::endl;\n";
        outFile << "    \n";
        outFile << "    return 0;\n";
        outFile << "}\n";
        
        outFile.close();
        std::cout << "\n模板函数代码已保存到文件: " << randomFileName << std::endl;
    } else {
        std::cout << "无法创建文件!" << std::endl;
    }
    
    return 0;
}