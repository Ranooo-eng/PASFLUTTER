import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ujian/controller/cart_controller.dart';
import 'package:ujian/controller/detailmakanan_controller.dart';
import 'package:ujian/components/food_image.dart';

class DetailMakananPage extends StatelessWidget {
  DetailMakananPage({super.key});

  final DetailMakananController c = Get.put(DetailMakananController());

  @override
  Widget build(BuildContext context) {
    final m = c.makanan;
    return Scaffold(
      appBar: AppBar(title: Text(m.namaMakanan)),
      body: ListView(
        children: [
          FoodImage(url: m.gambarMakanan, height: 240, width: double.infinity),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(m.namaMakanan,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Row(children: [
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                  const SizedBox(width: 4),
                  Text(m.ratingMakanan),
                ]),
                const SizedBox(height: 8),
                Text(rupiah(m.hargaMakanan),
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.green)),
                const SizedBox(height: 12),
                Text(m.deskripsiMakanan),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Jumlah",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    Obx(() => Row(children: [
                          IconButton.outlined(
                              onPressed: c.kurangQty,
                              icon: const Icon(Icons.remove)),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            child: Text("${c.qty.value}",
                                style: const TextStyle(fontSize: 18)),
                          ),
                          IconButton.filled(
                              onPressed: c.tambahQty,
                              icon: const Icon(Icons.add)),
                        ])),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Obx(() => ElevatedButton(
                onPressed: c.masukKeranjang,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: Text("Tambah ke Keranjang • ${rupiah(c.totalHarga)}"),
              )),
        ),
      ),
    );
  }
}