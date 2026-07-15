Future<Map<String, dynamic>> fetchOrder(int orderId) async {
  await Future.delayed(Duration(seconds: 2));

  if (orderId <= 0) {
    throw Exception("รหัสคําสั่งซื้อไม่ถูกต้อง");
  }

  return {
    "id": orderId,
    "menu": "มัทฉะลาเต้",
    "total": 55
  };
}

Future<String> trackOrder() async {
  return Future.delayed(Duration(seconds: 1), () => 'รับออเดอร์แล้ว');
}
Future<String> trackOrder1() async {
  return Future.delayed(Duration(seconds: 1), () => 'กําลังจัดทํา');
}

Future<String> trackOrder2() async {
  return Future.delayed(Duration(seconds: 1), () => 'จัดทําเสร็จแล้ว');
}

Future<void> main() async {
  try {
    var profile = await fetchOrder(1);

    print("เริ่มโหลดข้อมูล");
    print(profile);
  } catch (e) {
    print("เกิดข้อผิดพลาด:$e");
  } finally {
    print("จบรายการ");
  }
    print('---');

  try {
    var profile = await fetchOrder(-1);

    print(profile);
  } catch (e) {
    print("เกิดข้อผิดพลาด: $e");
  } finally {
    print("จบรายการ");
  }
    print('---'); 
  String order1 = await trackOrder();
  String order2 = await trackOrder1();
  String order3 = await trackOrder2();

  print('สถานะ: $order1');
  print('สถานะ: $order2');
  print('สถานะ: $order3');
  print("ติดตามสถานะเสร็จสิ้น");

}