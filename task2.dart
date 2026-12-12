void main() {
  task1PrintListElements();
  print('\n==============================\n');
  task2CalculateSum();
  print('\n==============================\n');
  task3CountEvenNumbers();
  print('\n==============================\n');
  task4FindLargestNumber();
  print('\n==============================\n');
  task5CreateNewList();
  print('\n==============================\n');
  task6SearchForNumber();
}

// Task 1: Print List Elements
void task1PrintListElements() {
  List<int> numbers = [5, 10, 15, 20, 25];

  print('- Task 1: Print List Elements -');
  for (int i = 0; i < numbers.length; i++) {
    print(numbers[i]);
  }
}

// Task 2: Calculate the Sum
void task2CalculateSum() {
  List<int> numbers = [10, 20, 30, 40, 50];
  int sum = 0;

  for (int i = 0; i < numbers.length; i++) {
    sum += numbers[i];
  }

  print(' Task 2: Calculate the Sum ');
  print('Sum: $sum');
}

// Task 3: Count Even Numbers
void task3CountEvenNumbers() {
  List<int> numbers = [3, 8, 12, 7, 5, 10, 15, 20];
  int evenCount = 0;

  for (int i = 0; i < numbers.length; i++) {
    if (numbers[i] % 2 == 0) {
      evenCount++;
    }
  }

  print(' Task 3: Count Even Numbers ');
  print('Even Numbers Count: $evenCount');
}

// Task 4: Find the Largest Number
void task4FindLargestNumber() {
  List<int> numbers = [12, 45, 7, 89, 23, 56];
  int largest = numbers[0];

  for (int i = 1; i < numbers.length; i++) {
    if (numbers[i] > largest) {
      largest = numbers[i];
    }
  }

  print(" Task 4: Find the Largest Number ");
  print('Largest Number: $largest');
}

// Task 5: Create a New List (Positive Numbers Only)
void task5CreateNewList() {
  List<int> numbers = [-5, 10, -3, 20, 0, 15, -8];
  List<int> positiveNumbers = [];

  for (int i = 0; i < numbers.length; i++) {
    if (numbers[i] > 0) {
      positiveNumbers.add(numbers[i]);
    }
  }

  print(" Task 5: Create a New List ");
  print('Positive Numbers: $positiveNumbers');
}

// Task 6: Search for a Number
void task6SearchForNumber() {
  List<int> numbers = [10, 25, 30, 10, 45, 10, 50];
  int target = 10;

  bool isFound = false;
  int count = 0;

  for (int i = 0; i < numbers.length; i++) {
    if (numbers[i] == target) {
      isFound = true;
      count++;
    }
  }

  print(' Task 6: Search for a Number ');
  print('Target $target found: $isFound');
  print('Count: $count');
}


