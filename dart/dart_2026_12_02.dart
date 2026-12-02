void main() {
  final calculator = Calculator();
  
  print('Simple Calculator');
  print('================');
  print('Enter two numbers and an operator (+, -, *, /)');
  print('');
  
  stdout.write('First number: ');
  final firstInput = stdin.readLineSync() ?? '';
  final first = double.tryParse(firstInput);
  
  if (first == null) {
    print('Invalid number entered');
    return;
  }
  
  stdout.write('Operator: ');
  final operator = stdin.readLineSync() ?? '';
  
  stdout.write('Second number: ');
  final secondInput = stdin.readLineSync() ?? '';
  final second = double.tryParse(secondInput);
  
  if (second == null) {
    print('Invalid number entered');
    return;
  }
  
  final result = calculator.calculate(first, second, operator);
  print('Result: $result');
}

class Calculator {
  double calculate(double a, double b, String operator) {
    switch (operator) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        if (b == 0) {
          throw Exception('Cannot divide by zero');
        }
        return a / b;
      default:
        throw Exception('Invalid operator');
    }
  }
}

import 'dart:io';
