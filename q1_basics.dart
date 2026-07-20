const double vatRate = 0.07;

double calcTotal({
  required int price,
  required int qty,
  double discount = 0,
}) {
  return (price * qty - discount) * (1 + vatRate);
}

void main() {
  final String shopName = "Dart Cafe";

  print("ร้าน: $shopName");
  print("อัตราภาษี: $vatRate");
  print("----------------");

  List<String> categories = [
    "เครื่องดื่ม",
    "ของคาว",
    "ของหวาน",
  ];

  Map<String, int> menu = {
    "มัทฉะลาเต้": 45,
    "ผัดกะเพราหมูสับไข่ดาว": 60,
    "กล้วยทอด": 20,
    "นํ้าเปล่า": 7,
  };

  print("หมวดเมนู: $categories");

  print("จำนวนเมนูทั้งหมด: ${menu.length}");

  print("ราคามัทฉะลาเต้: ${menu["มัทฉะลาเต้"]} บาท");

  print("----------------");

  print("เมนูราคา 50 บาทขึ้นไป");

  for (var item in menu.entries) {
    if (item.value >= 50) {
      print("${item.key} : ${item.value} บาท");
    }
  }

  print("----------------");

  double total1 = calcTotal(
    price: 60,
    qty: 2,
    discount: 0 //ผัดกะเพราหมูสับไข่ดาว 2 จาน แบบไม่มีส่วนลด
  );

  double total2 = calcTotal(
    qty: 2,
    price: 60,
    discount: 10, //ผัดกะเพราหมูสับไข่ดาว 2 จาน แบบมีส่วนลด 10 บาท
  );

  print("ยอดสุทธิ (ไม่มีส่วนลด): $total1");
  print("ยอดสุทธิ (มีส่วนลด): $total2");

  print("----------------");

  String? coupon;

  print("ความยาวcoupon: ${coupon?? 0}");

  coupon ??= "NO-COUPON";

  print("Coupon: $coupon");
}