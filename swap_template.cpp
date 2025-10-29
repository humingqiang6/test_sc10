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

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& filename) {
    // 先交换值
    swap(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 重载版本：不自动交换，只保存当前值到文件
template<typename T>
void saveToRandomFile(const T& a, const T& b, const std::string& prefix = "swap_data") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999);
    
    std::ostringstream oss;
    oss << prefix << "_" << dis(gen) << ".txt";
    std::string filename = oss.str();
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Original values:\n";
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n";
        
        // 执行交换
        T temp_a = a;
        T temp_b = b;
        swap(temp_a, temp_b);
        
        file << "\nAfter swap:\n";
        file << "First value: " << temp_a << "\n";
        file << "Second value: " << temp_b << "\n";
        
        file.close();
        std::cout << "Data saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：使用整数
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    
    saveToRandomFile(x, y, "int_swap");
    
    // 示例：使用浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nOriginal values: a = " << a << ", b = " << b << std::endl;
    
    saveToRandomFile(a, b, "double_swap");
    
    // 示例：使用字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nOriginal values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    saveToRandomFile(str1, str2, "string_swap");
    
    return 0;
}