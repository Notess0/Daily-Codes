void main() {
  print('=== Temperature Converter ===\n');
  
  double celsius = 25.0;
  double fahrenheit = celsiusToFahrenheit(celsius);
  double kelvin = celsiusToKelvin(celsius);
  
  print('$celsius°C = $fahrenheit°F = $kelvin K\n');
  
  List<double> temperatures = [0, 10, 20, 30, 40, 100];
  print('Conversion Table:');
  print('Celsius | Fahrenheit | Kelvin');
  print('-' * 35);
  
  for (double temp in temperatures) {
    double f = celsiusToFahrenheit(temp);
    double k = celsiusToKelvin(temp);
    print('${temp.toStringAsFixed(1).padRight(7)} | ${f.toStringAsFixed(1).padRight(10)} | ${k.toStringAsFixed(1)}');
  }
  
  print('\n=== Statistics ===');
  List<int> numbers = [5, 12, 8, 23, 15, 42, 7];
  print('Numbers: $numbers');
  print('Sum: ${calculateSum(numbers)}');
  print('Average: ${calculateAverage(numbers).toStringAsFixed(2)}');
  print('Max: ${numbers.reduce((a, b) => a > b ? a : b)}');
  print('Min: ${numbers.reduce((a, b) => a < b ? a : b)}');
}

double celsiusToFahrenheit(double celsius) {
  return (celsius * 9/5) + 32;
}

double celsiusToKelvin(double celsius) {
  return celsius + 273.15;
}

int calculateSum(List<int> numbers) {
  int sum = 0;
  for (int num in numbers) {
    sum += num;
  }
  return sum;
}

double calculateAverage(List<int> numbers) {
  return calculateSum(numbers) / numbers.length;
}
