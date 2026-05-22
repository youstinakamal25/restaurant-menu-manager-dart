
import 'dart:io';

void main() {
  Map<String, double> meals = {};

  print(" Restaurant Menu Manager ");

  stdout.write("Please enter the number of meals (1-10): ");

  int? mealCount = int.tryParse(stdin.readLineSync()!);

  if (mealCount == null) {
    print("Please enter a valid number");
    return;
  }

  if (mealCount < 1 || mealCount > 10) {
    print("Please enter a number between 1 and 10");
    return;
  }

  for (int i = 1; i <= mealCount; i++) {
    stdout.write("\nEnter meal name: ");
    String name = stdin.readLineSync()!;

    stdout.write("Enter meal price: ");
    double? price = double.tryParse(stdin.readLineSync()!);

    if (price == null) {
      print("Please enter a valid price");
      return;
    }

    meals[name] = price;
  }

  print("\n MENU ");
  int count = 1;
  meals.forEach((meal, price) {
    print("$count. $meal ---> $price EGP");
    count++;
  });
}
