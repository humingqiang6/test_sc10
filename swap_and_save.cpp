#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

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
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::ostringstream oss;
    oss << "swap_output_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：将交换后的值保存到随机命名的文件中
template<typename T>
void save_to_random_file(const T& a, const T& b, const std::string& description = "") {
    std::string filename = generate_random_filename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << description << std::endl;
        }
        file << "Value A: " << a << std::endl;
        file << "Value B: " << b << std::endl;
        file.close();
        
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例1：交换整数
    int int_a = 10, int_b = 20;
    std::cout << "Before swap - int_a: " << int_a << ", int_b: " << int_b << std::endl;
    swap_values(int_a, int_b);
    std::cout << "After swap - int_a: " << int_a << ", int_b: " << int_b << std::endl;
    save_to_random_file(int_a, int_b, "Integer swap result:");
    
    // 示例2：交换浮点数
    double double_a = 3.14, double_b = 2.71;
    std::cout << "\nBefore swap - double_a: " << double_a << ", double_b: " << double_b << std::endl;
    swap_values(double_a, double_b);
    std::cout << "After swap - double_a: " << double_a << ", double_b: " << double_b << std::endl;
    save_to_random_file(double_a, double_b, "Double swap result:");
    
    // 示例3：交换字符串
    std::string str_a = "Hello", str_b = "World";
    std::cout << "\nBefore swap - str_a: " << str_a << ", str_b: " << str_b << std::endl;
    swap_values(str_a, str_b);
    std::cout << "After swap - str_a: " << str_a << ", str_b: " << str_b << std::endl;
    save_to_random_file(str_a, str_b, "String swap result:");
    
    return 0;
}