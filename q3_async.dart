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

Stream<String> trackOrderStream() async* {
  await Future.delayed(Duration(seconds: 1));
  yield 'รับออเดอร์แล้ว';
  await Future.delayed(Duration(seconds: 1));
  yield 'กําลังจัดทํา';
  await Future.delayed(Duration(seconds: 1));
  yield 'จัดทําเสร็จแล้ว';
}

Future<void> main() async {
  try {
    var profile = await fetchOrder(1);

    print("เริ่มโหลดข้อมูล. . .");
    print("ได้รับข้อมูลออร์เดอร์: $profile");
  } catch (e) {
    print("เกิดข้อผิดพลาด:$e");
  } finally {
    print("จบรายการ");
  }
    print('---------------');

  try {
    var profile = await fetchOrder(-1);

    print(profile);
  } catch (e) {
    print("เกิดข้อผิดพลาด: $e");
  } finally {
    print("จบรายการ");
  }
    print('---------------'); 

  await for (var order in trackOrderStream()) {
    print('สถานะ: $order');
  }
  print("ติดตามสถานะเสร็จสิ้น");

}