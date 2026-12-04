#include <iostream>
#include <vector>
#include <algorithm>
#include <string>

struct Person {
    std::string name;
    int age;
    
    Person(std::string n, int a) : name(n), age(a) {}
};

void displayPeople(const std::vector<Person>& people) {
    std::cout << "\n--- People List ---\n";
    for (const auto& person : people) {
        std::cout << person.name << ", Age: " << person.age << "\n";
    }
}

int main() {
    std::vector<Person> people;
    
    people.emplace_back("Alice", 28);
    people.emplace_back("Bob", 35);
    people.emplace_back("Charlie", 22);
    people.emplace_back("Diana", 30);
    
    displayPeople(people);
    
    std::sort(people.begin(), people.end(), 
        [](const Person& a, const Person& b) {
            return a.age < b.age;
        });
    
    std::cout << "\n--- Sorted by Age ---\n";
    displayPeople(people);
    
    auto young = std::find_if(people.begin(), people.end(),
        [](const Person& p) { return p.age < 25; });
    
    if (young != people.end()) {
        std::cout << "\nYoungest person under 25: " << young->name << "\n";
    }
    
    return 0;
}
