import 'dart:io';

class Product {
  String name;
  double price;
  int quantity;

  Product(this.name, this.price, this.quantity);

  @override
  String toString() {
    return 'Name: $name | Price: \$${price.toStringAsFixed(2)} | Quantity: $quantity';
  }
}

void main() {
  List<Product> products = [];

  while (true) {
    print('1. Add Product');
    print('2. View Products');
    print('3. Sell Product');
    print('4. Exit');
    stdout.write('Choose an option: ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        _addProduct(products);
        break;
      case '2':
        _viewProducts(products);
        break;
      case '3':
        _sellProduct(products);
        break;
      case '4':
        print('Exit');
        return;
      default:
        print('Invalid choice.');
    }
  }
}


void _addProduct(List<Product> products) {
  stdout.write('Enter product name: ');
  String? name = stdin.readLineSync();
  if (name == null || name.trim().isEmpty) {
    print('Product name cannot be empty.');
    return;
  }

  stdout.write('Enter price: ');
  double? price = double.tryParse(stdin.readLineSync() ?? '');
  if (price == null || price < 0) {
    print('Invalid price.');
    return;
  }

  stdout.write('Enter quantity: ');
  int? quantity = int.tryParse(stdin.readLineSync() ?? '');
  if (quantity == null || quantity < 0) {
    print('Invalid quantity.');
    return;
  }

  products.add(Product(name.trim(), price, quantity));
  print(' Product added successfully.');
}

// View products
void _viewProducts(List<Product> products) {
  if (products.isEmpty) {
    print('No products available.');
    return;
  }
  print('\n--- Product List ---');
  for (int i = 0; i < products.length; i++) {
    print('${i + 1}. ${products[i]}');
  }
}

// Sell product
void _sellProduct(List<Product> products) {
  if (products.isEmpty) {
    print('No products to sell.');
    return;
  }

  _viewProducts(products);
  stdout.write('Enter product number to sell: ');
  int? index = int.tryParse(stdin.readLineSync() ?? '');
  if (index == null || index < 1 || index > products.length) {
    print('Invalid product number.');
    return;
  }

  stdout.write('Enter quantity to sell: ');
  int? qty = int.tryParse(stdin.readLineSync() ?? '');
  if (qty == null || qty <= 0) {
    print('Invalid quantity.');
    return;
  }

  Product selected = products[index - 1];
  if (qty > selected.quantity) {
    print('Not enough stock available.');
    return;
  }

  selected.quantity -= qty;
  print('Sold $qty of ${selected.name}. Remaining: ${selected.quantity}');
}

