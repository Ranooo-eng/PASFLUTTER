import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ujian/controller/hitung_controller.dart';

class HitungPage extends StatelessWidget {
  const HitungPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Hitung());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Transaksi Pembelian"),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(controller.makanan.gambarMakanan, height: 150),
            const SizedBox(height: 10),
            Text(
              controller.makanan.namaMakanan,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "Harga: Rp ${controller.makanan.hargaMakanan}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: controller.jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Jumlah Makanan",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.hitungTotal(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade700,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Bayar"),
              ),
            ),
            const SizedBox(height: 24),

            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Subtotal: Rp ${controller.subtotal.value}"),
                  Text("PPN (5%): Rp ${controller.nominalPajak.value}"),
                  const Divider(),
                  Text(
                    "Total Bayar: Rp ${controller.totalBayar.value}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}