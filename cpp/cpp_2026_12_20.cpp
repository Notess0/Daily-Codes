#include <iostream>
#include <vector>
#include <algorithm>
#include <string>

int main() {
    std::vector<int> numbers = {5, 2, 8, 1, 9, 3, 7, 4, 6};
    
    std::cout << "Original numbers: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << "\n";
    
    std::sort(numbers.begin(), numbers.end());
    
    std::cout << "Sorted numbers: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << "\n";
    
    auto max_num = *std::max_element(numbers.begin(), numbers.end());
    auto min_num = *std::min_element(numbers.begin(), numbers.end());
    
    std::cout << "Maximum: " << max_num << "\n";
    std::cout << "Minimum: " << min_num << "\n";
    
    int sum = 0;
    for (int num : numbers) {
        sum += num;
    }
    
    double average = static_cast<double>(sum) / numbers.size();
    
    std::cout << "Sum: " << sum << "\n";
    std::cout << "Average: " << average << "\n";
    
    auto even_count = std::count_if(numbers.begin(), numbers.end(), 
                                     [](int n) { return n % 2 == 0; });
    
    std::cout << "Even numbers count: " << even_count << "\n";
    
    return 0;
}
