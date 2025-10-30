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
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：交换两个变量的值并保存到随机命名的文件中
template<typename T>
std::string swap_and_save(T& a, T& b) {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 将交换后的值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
    
    return filename;
}

// 显示变量值的辅助函数
template<typename T>
void print_values(const T& a, const T& b, const std::string& title) {
    std::cout << title << std::endl;
    std::cout << "a = " << a << ", b = " << b << std::endl;
}

int main() {
    // 示例1：整数交换
    int int_a = 10, int_b = 20;
    print_values(int_a, int_b, "Before integer swap:");
    std::string int_filename = swap_and_save(int_a, int_b);
    print_values(int_a, int_b, "After integer swap:");
    
    // 示例2：浮点数交换
    double double_a = 3.14, double_b = 2.71;
    print_values(double_a, double_b, "Before double swap:");
    std::string double_filename = swap_and_save(double_a, double_b);
    print_values(double_a, double_b, "After double swap:");
    
    // 示例3：字符串交换
    std::string str_a = "Hello", str_b = "World";
    print_values(str_a, str_b, "Before string swap:");
    std::string str_filename = swap_and_save(str_a, str_b);
    print_values(str_a, str_b, "After string swap:");
    
    return 0;
}