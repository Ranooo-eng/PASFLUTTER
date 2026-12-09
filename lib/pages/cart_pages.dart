import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ujian/controller/cart_controller.dart';
import 'package:ujian/components/food_image.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final CartController cart = Get.find<CartController>();

  void _pesan() {
    final total = cart.totalBayar;
    final jumlah = cart.totalItem;
    cart.kosongkan();
    Get.dialog(
      AlertDialog(
        title: const Text("Pesanan Berhasil 🎉"),
        content: Text(
            "$jumlah item sedang disiapkan.\nTotal dibayar: ${rupiah(total)}"),
        actions: [
          TextButton(
            onPressed: () {
              Get.back(); 
              Get.back(); 
            },
            child: const Text("OK"),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  Widget _row(String label, String value,
      {Color? color, bool bold = false}) {
    final style = TextStyle(
      color: color,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontSize: bold ? 16 : 14,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: Obx(() {
        if (cart.items.isEmpty) {
          return const Center(child: Text("Keranjang masih kosong"));
        }
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: cart.items.length,
                itemBuilder: (_, i) {
                  final item = cart.items[i];
                  final m = item.makanan;
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(children: [
                        FoodImage(
                            url: m.gambarMakanan,
                            height: 64,
                            width: 64,
                            radius: 8),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(m.namaMakanan,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              Text(rupiah(m.hargaMakanan),
                                  style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                        IconButton(
                            onPressed: () => cart.kurang(m),
                            icon: const Icon(Icons.remove_circle_outline)),
                        Text("${item.qty}",
                            style: const TextStyle(fontSize: 16)),
                        IconButton(
                            onPressed: () => cart.tambah(m),
                            icon: const Icon(Icons.add_circle,
                                color: Colors.green)),
                      ]),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.08), blurRadius: 8)
                ],
              ),
              child: SafeArea(
                top: false,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  if (cart.hintDiskon != null)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text("🏷️ ${cart.hintDiskon}",
                          style: TextStyle(color: Colors.orange[900])),
                    ),
                  _row("Subtotal", rupiah(cart.subtotal)),
                  if (cart.diskonPersen > 0)
                    _row("Diskon ${cart.diskonPersen}%",
                        "- ${rupiah(cart.nominalDiskon)}",
                        color: Colors.green),
                  _row("PPN ${CartController.ppnPersen}%",
                      rupiah(cart.nominalPpn)),
                  const Divider(),
                  _row("Total Bayar", rupiah(cart.totalBayar), bold: true),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _pesan,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Pesan Sekarang • ${rupiah(cart.totalBayar)}"),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        );
      }),
    );
  }
}