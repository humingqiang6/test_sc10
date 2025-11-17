#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 模板函数：生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 15);
    
    std::stringstream ss;
    ss << "output_";
    
    // 生成16位随机十六进制数作为文件名
    for(int i = 0; i < 16; ++i) {
        int val = dis(gen);
        if(val < 10) {
            ss << val;
        } else {
            ss << char('a' + val - 10);
        }
    }
    ss << extension;
    
    return ss.str();
}

// 模板函数：交换两个变量并保存到随机命名的文件中
template<typename T>
std::string swapAndSave(T& a, T& b, const std::string& variableName = "variable") {
    // 交换前先保存原始值
    T originalA = a;
    T originalB = b;
    
    // 交换值
    swap(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 将交换前后的值保存到文件
    std::ofstream file(filename);
    if(file.is_open()) {
        file << "Variable swap result:\n";
        file << "Variable name: " << variableName << "\n";
        file << "Before swap: " << variableName << "1 = " << originalA 
             << ", " << variableName << "2 = " << originalB << "\n";
        file << "After swap: " << variableName << "1 = " << a 
             << ", " << variableName << "2 = " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
    
    return filename;
}

// 示例用法
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    std::string filename1 = swapAndSave(x, y, "int_var");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    std::string filename2 = swapAndSave(a, b, "double_var");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    std::string filename3 = swapAndSave(str1, str2, "string_var");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}