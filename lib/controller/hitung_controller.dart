import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ujian/models/makanan_model.dart';

class Hitung extends GetxController {
  late Makananmodel makanan;

  final jumlahController = TextEditingController(text: '1');

  var subtotal = 0.0.obs;
  var nominalPajak = 0.0.obs;
  var totalBayar = 0.0.obs;
  var sudahDihitung = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      makanan = Get.arguments as Makananmodel;
    }
  }

  void hitungTotal() {
    int jumlah = int.tryParse(jumlahController.text) ?? 0;

    if (jumlah <= 0) {
      Get.snackbar(
        "Peringatan",
        "Jumlah makanan minimal 1",
      );
      return;
    }

    subtotal.value = (makanan.hargaMakanan * jumlah).toDouble();
    nominalPajak.value = subtotal.value * 0.05;
    totalBayar.value = subtotal.value + nominalPajak.value;
    sudahDihitung.value = true;

    Get.snackbar(
      "Pembayaran Berhasil",
      "Subtotal: Rp ${subtotal.value}\nPPN (5%): Rp ${nominalPajak.value}\nTotal Bayar: Rp ${totalBayar.value}",
    );
  }

  @override
  void onClose() {
    jumlahController.dispose();
    super.onClose();
  }
}