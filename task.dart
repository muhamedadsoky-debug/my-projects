void main() {
  task1AboutMe();
  print('\n==============================\n');
  task2FavoriteThings();
  print('\n==============================\n');
  task3ShoppingReceipt();
  print('\n==============================\n');
  task4StudentGrades();
  print('\n==============================\n');
  task5MovieInformation();
}

void task1AboutMe() {
  String name = 'Ahmed';
  int age = 21;
  String country = 'Egypt';
  bool isStudent = true;

  print('- Task 1: About Me -');
  print('Name: $name');
  print('Age: $age');
  print('Country: $country');
  print('Is Student: $isStudent');
}

void task2FavoriteThings() {
  String favoriteProgrammingLanguage = 'Dart';
  String favoriteColor = 'Blue';
  int favoriteNumber = 7;
  String favoriteFood = 'Koshary';

  print('- Task 2: Favorite Things -');
  print('Favorite Programming Language: $favoriteProgrammingLanguage');
  print('Favorite Color: $favoriteColor');
  print('Favorite Number: $favoriteNumber');
  print('Favorite Food: $favoriteFood');
}

void task3ShoppingReceipt() {
  String productName = 'Wireless Mouse';
  double price = 15.5;
  int quantity = 3;
  bool isAvailable = true;

  double totalPrice = price * quantity;

  print('--- Task 3: Shopping Receipt --');
  print('Product: $productName');
  print('Price: $price');
  print('Quantity: $quantity');
  print('Available: $isAvailable');
  print('Total Price: $totalPrice');
}

void task4StudentGrades() {
  String studentName = 'Sara';
  double mathGrade = 92.5;
  double englishGrade = 88.0;
  double programmingGrade = 96.5;
  bool isPresent = true;

  double averageGrade = (mathGrade + englishGrade + programmingGrade) / 3;

  print('- Task 4: Student Grades -');
  print('Student Name: $studentName');
  print('Math Grade: $mathGrade');
  print('English Grade: $englishGrade');
  print('Programming Grade: $programmingGrade');
  print('Attendance Status (Present): $isPresent');
  print('Average Grade: $averageGrade');
}

void task5MovieInformation() {
  String movieName = 'Inception';
  int releaseYear = 2010;
  double rating = 8.8;
  bool isOnNetflix = true;
  int mainActorsCount = 5;

  print('--- Task 5: Movie Summary ---');
  print('Movie: $movieName ($releaseYear)');
  print('Rating: $rating / 10');
  print('Available on Netflix: $isOnNetflix');
  print('Number of Main Actors: $mainActorsCount');
}