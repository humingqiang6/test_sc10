#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

int main() {
    // Initialize array with some numbers
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5, 6, 4};
    
    // Find the maximum element
    int max_num = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    
    int random_num = dis(gen);
    std::string filename = "result_" + std::to_string(random_num) + ".txt";
    
    // Save the maximum number to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum number in the array: " << max_num << std::endl;
        file.close();
        std::cout << "Maximum number found: " << max_num << std::endl;
        std::cout << "Result saved to file: " << filename << std::endl;
    } else {
        std::cout << "Unable to open file for writing." << std::endl;
        return 1;
    }
    
    return 0;
}