import 'package:get/get.dart';
import 'package:ujian/controller/cart_controller.dart';
import 'package:ujian/models/makanan_model.dart';

class DetailMakananController extends GetxController {
  late final Makananmodel makanan;
  final qty = 1.obs;

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments as Makananmodel;
  }

  int get totalHarga => makanan.hargaMakanan * qty.value;

  void tambahQty() => qty.value++;
  void kurangQty() {
    if (qty.value > 1) qty.value--;
  }

  void masukKeranjang() {
    Get.find<CartController>().tambah(makanan, qty: qty.value);
    Get.back();
    Get.snackbar(
      "Ditambahkan",
      "${qty.value}x ${makanan.namaMakanan} masuk keranjang",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}