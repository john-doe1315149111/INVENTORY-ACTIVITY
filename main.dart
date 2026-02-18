import 'dart:io';

class Product {
  String name;
  double price;
  int quantity;

  Product(this.name, this.price, this.quantity);
}
void main() {
  List<Product> list = [];

  while (true) {
    print("\n1 Add\n2 View\n3 Sell\n4 Exit");
    stdout.write("Choice: ");
    String? c = stdin.readLineSync();

    if (c == "1") {
      stdout.write("Product Name: ");
      String n = stdin.readLineSync()!;
      stdout.write("Product Price: ");
      double p = double.parse(stdin.readLineSync()!);
      stdout.write("Quantity: ");
      int q = int.parse(stdin.readLineSync()!);
      list.add(Product(n, p, q));
    }

    else if (c == "2") {
      for (var i in list) {
        print("${i.name}  ${i.price}  ${i.quantity}");
      }
    }

    else if (c == "3") {
      stdout.write("Product Name: ");
      String n = stdin.readLineSync()!;
      for (var i in list) {
        if (i.name == n) {
          stdout.write("Quantity: ");
          int q = int.parse(stdin.readLineSync()!);
          if (q <= i.quantity) {
            i.quantity -= q;
          } else {
            print("Not enough stock");
          }
        }
      }
    }

    else if (c == "4") break;
  }
}