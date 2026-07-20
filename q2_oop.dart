abstract class MenuItem {
  final String name;
  final double basePrice;

  MenuItem(this.name, this.basePrice);

  double price();

  void show() {
    print("$name - ${price()} บาท");
  }
}

class Drink extends MenuItem {
  final int toppings;

  Drink(
    String name,
    double basePrice,
    this.toppings,
  ) : super(name, basePrice);


  @override
  double price() {
    return basePrice + (10 * toppings);
  }
}

class Food extends MenuItem {
  final String size;

  Food(
    String name,
    double basePrice,
    this.size,
  ) : super(name, basePrice);

  @override
  double price() {
    double multiplier;

    switch (size) {
      case "S":
        multiplier = 1.0;
        break;

      case "M": //พิเศษ
        multiplier = 1.2;
        break;

      case "L": //พิเศษมาก
        multiplier = 1.5;
        break;

      default:
        multiplier = 1.0;
    }

    return basePrice * multiplier;
  }
}

class Order {
  final List<MenuItem> items;

  Order({required this.items});

  void showOrder() {
    double total = 0;
    for (var item in items) {
      item.show();
      total += item.price();
    }
    print("ยอดรวมทั้งสิ้น: $total บาท");
    print('---------------');
  }
}

void main() {

  Drink drink = Drink(
    "มัทฉะลาเต้",
    45,
    2,
  );

  Food food = Food(
    "ข้าวกะเพรา",
    50,
    "L",
  );

  Drink drink2 = Drink(
    "ชาเขียวเย็น",
    40,
    1,
  );

  Food food2 = Food(
    "ข้าวผัดไข่",
    40,
    "M",
  );

  Order order = Order(
    items: [drink, food, drink2, food2],
  );

  order.showOrder();
}
