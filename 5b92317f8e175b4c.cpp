#include <iostream>
#include <algorithm>
#include <vector>

int main() {
    std::vector<int> arr = {5, 12, 3, 89, 45, 23, 67, 91, 34, 7};
    
    if (arr.empty()) {
        std::cout << "Массив пуст!" << std::endl;
        return 0;
    }
    
    int max_value = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Максимальное число в массиве: " << max_value << std::endl;
    
    return 0;
}
