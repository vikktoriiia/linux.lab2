#include <iostream>
#include "calculator.h"

int main() {
    Calculator c;
    double a = 5, b = 2;

    std::cout << "Add: " << c.Add(a, b) << std::endl;
    std::cout << "Sub: " << c.Sub(a, b) << std::endl;

    return 0;
}
