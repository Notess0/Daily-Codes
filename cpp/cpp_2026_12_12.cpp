#include <iostream>
#include <vector>
#include <algorithm>
#include <string>

struct Person {
    std::string name;
    int age;
    
    Person(const std::string& n, int a) : name(n), age(a) {}
};

int main() {
    std::vector<Person> people;
    
    people.emplace_back("Alice", 28);
    people.emplace_back("Bob", 35);
    people.emplace_back("Charlie", 22);
    people.emplace_back("Diana", 31);
    people.emplace_back("Eve", 26);
    
    std::cout << "Original list:\n";
    for (const auto& person : people) {
        std::cout << person.name << " - " << person.age << " years old\n";
    }
    
    std::sort(people.begin(), people.end(), 
        [](const Person& a, const Person& b) {
            return a.age < b.age;
        });
    
    std::cout << "\nSorted by age:\n";
    for (const auto& person : people) {
        std::cout << person.name << " - " << person.age << " years old\n";
    }
    
    auto adults = std::count_if(people.begin(), people.end(),
        [](const Person& p) { return p.age >= 30; });
    
    std::cout << "\nPeople aged 30 or older: " << adults << "\n";
    
    return 0;
}
