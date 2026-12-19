void main() {
  task1NumberListAnalyzer();
  print('\n==============================\n');
  task2ProductPriceManager();
  print('\n==============================\n');
  task3FunctionsPractice();
  print('\n==============================\n');
  task4WordCounter();
  print('\n==============================\n');
  task5StudentGrades();
  print('\n==============================\n');
  task6ShoppingCart();
}

void task1NumberListAnalyzer() {
  List<int> numbers = [12, 55, 7, 88, 34, 61, 20, 95, 43, 50];
  List<int> evens = [];
  List<int> odds = [];

  int largest = numbers[0];
  int smallest = numbers[0];
  int sum = 0;
  int greaterThan50Count = 0;

  for (int num in numbers) {
    if (num % 2 == 0) {
      evens.add(num);
    } else {
      odds.add(num);
    }

    if (num > largest) largest = num;
    if (num < smallest) smallest = num;

    sum += num;
    if (num > 50) greaterThan50Count++;
  }

  double average = sum / numbers.length;

  print('--- Task 1: Number List Analyzer ---');
  print('Even numbers: $evens');
  print('Odd numbers: $odds');
  print('Largest: $largest, Smallest: $smallest');
  print('Sum: $sum, Average: $average');
  print('Count > 50: $greaterThan50Count');
}

void task2ProductPriceManager() {
  Map<String, double> products = {
    'Laptop': 15000.0,
    'Mouse': 250.0,
    'Keyboard': 500.0,
    'Cable': 75.0,
    'Stand': 90.0,
  };

  String maxName = products.keys.first;
  double maxPrice = products.values.first;
  String minName = products.keys.first;
  double minPrice = products.values.first;
  double totalPrice = 0;
  List<String> above100 = [];

  print('--- Task 2: Product Price Manager ---');
  products.forEach((name, price) {
    print('$name: $price');
    totalPrice += price;

    if (price > maxPrice) {
      maxPrice = price;
      maxName = name;
    }
    if (price < minPrice) {
      minPrice = price;
      minName = name;
    }
    if (price > 100) {
      above100.add(name);
    }
  });

  print('Most expensive: $maxName ($maxPrice)');
  print('Cheapest: $minName ($minPrice)');
  print('Total price: $totalPrice');
  print('Products > 100: $above100');
}

void task3FunctionsPractice() {
  List<int> numbers = [10, 25, 3, 40, 18, 55, 12];

  print('--- Task 3: Functions Practice ---');
  print('Sum: ${sumList(numbers)}');
  print('Average: ${averageList(numbers)}');
  print('Largest: ${largestInList(numbers)}');
  print('Even count: ${countEvensInList(numbers)}');
  print('Greater than 20: ${numbersGreaterThan20(numbers)}');
}

int sumList(List<int> nums) {
  int sum = 0;
  for (int n in nums) sum += n;
  return sum;
}

double averageList(List<int> nums) => sumList(nums) / nums.length;

int largestInList(List<int> nums) {
  int maxVal = nums[0];
  for (int n in nums) {
    if (n > maxVal) maxVal = n;
  }
  return maxVal;
}

int countEvensInList(List<int> nums) {
  int count = 0;
  for (int n in nums) {
    if (n % 2 == 0) count++;
  }
  return count;
}

List<int> numbersGreaterThan20(List<int> nums) {
  List<int> result = [];
  for (int n in nums) {
    if (n > 20) result.add(n);
  }
  return result;
}

void task4WordCounter() {
  List<String> words = ['dart', 'flutter', 'dart', 'code', 'flutter', 'dart', 'ui'];
  Map<String, int> counts = {};

  for (String w in words) {
    counts[w] = (counts[w] ?? 0) + 1;
  }

  String mostRepeated = counts.keys.first;
  int maxCount = counts.values.first;

  counts.forEach((word, count) {
    if (count > maxCount) {
      maxCount = count;
      mostRepeated = word;
    }
  });

  print('--- Task 4: Word Counter ---');
  print('Counts: $counts');
  print('Unique words: ${counts.keys.toList()}');
  print('Most repeated: $mostRepeated ($maxCount)');
  print('Total unique words: ${counts.length}');
}


 void task5StudentGrades() {
  var students = [
    {'name': 'Ahmed', 'grade': 85},
    {'name': 'Sara', 'grade': 92},
    {'name': 'Omar', 'grade': 45},
    {'name': 'Mona', 'grade': 78},
    {'name': 'Ali', 'grade': 38},
  ];

  var passed = [];
  var failed = [];
  var total = 0;

  var topName = students[0]['name'];
  var topGrade = students[0]['grade'] as int;

  print('--- Task 5: Student Grades ---');
  for (var s in students) {
    var name = s['name'];
    var grade = s['grade'] as int;
    print('$name: $grade');

    total += grade;

    if (grade >= 50) {
      passed.add(name);
    } else {
      failed.add(name);
    }

    if (grade > topGrade) {
      topGrade = grade;
      topName = name;
    }
  }

  var average = total / students.length;

  print('Passed: $passed');
  print('Failed: $failed');
  print('Average: $average');
  print('Highest: $topName ($topGrade)');
}

void task6ShoppingCart() {
  Map<String, double> catalog = {
    'Monitor': 800.0,
    'Mouse': 150.0,
    'Keyboard': 350.0,
    'Headset': 400.0,
    'Cable': 50.0,
  };
  List<String> cart = ['Monitor', 'Keyboard', 'Cable'];

  double total = 0;
  String mostExpensive = cart[0];
  double maxPrice = catalog[cart[0]]!;

  print('--- Task 6: Shopping Cart ---');
  for (String item in cart) {
    double price = catalog[item]!;
    print('$item: $price');
    total += price;
    if (price > maxPrice) {
      maxPrice = price;
      mostExpensive = item;
    }
  }

  double finalPrice = applyDiscountIfNeeded(total);
  print('Total: $total');
  print('Most expensive in cart: $mostExpensive ($maxPrice)');
  print('Final price after discount: $finalPrice');
}

double applyDiscountIfNeeded(double total) {
  return total > 1000 ? total * 0.90 : total;
}