#include <iostream>
#include <vector>
#include <algorithm>
#include <random>

int main() {
    // Create a random array for demonstration
    const int size = 10;
    std::vector<int> arr(size);
    
    // Initialize random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1, 100);
    
    // Fill the array with random numbers
    for (int i = 0; i < size; ++i) {
        arr[i] = dis(gen);
    }
    
    // Print the array
    std::cout << "Array: ";
    for (int i = 0; i < size; ++i) {
        std::cout << arr[i] << " ";
    }
    std::cout << std::endl;
    
    // Find the maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Maximum element in the array: " << max_element << std::endl;
    
    return 0;
}