  const double vatRate = 0.07;

  double calcTotal {
    required int price;
    required int qty;
  double discount;
  double vatRate = 0.07;
void main() {
  String shopName = "Dart Cafe";

  print('ร้าน: $shopName');
  print('อัตราภาษี (varRate): $vatRate');
  print('---');

  List<String> categories = ["เครื่องดื่ม", "ของคาว", "ของหวาน"];

  Map<String, int> menu = {
    "มัทฉะลาเต้" : 45,
    "ผัดกะเพราหมูสับไข่ดาว" : 60,
    "กล้วยอบ" : 10,
    "นํ้าเปล่า" : 7,
  };

  print('หมวดเมนู: $categories');
  print('จํานวนเมนูทั้งหมด: ${menu.length}');


  menu.forEach((mn,prc){
  if(mn.startsWith("ม")){
    print("ราคา$mn: $prc");
    }
  });
  print('---');

  print('เมนูราคา 50 บาทขึ้นไป:');
    for (var i in menu.entries) {
    if(i.value > 50) {
      print("ราคา${i.key}: ${i.value}");
    }
  }
  print('---');

  calcTotal fin2 = calcTotal()
  print('ยอดสุทธิ(ไม่มีส่วนลด): ${} ');

}
  class calcTotal {
    int price;
    int qty;
  double discount;
  double vatRate = 0.07;

  calcTotal(this.price, this.qty, this.discount);
  double get total => (price * qty - discount) * ( 1 + vatRate);

  }