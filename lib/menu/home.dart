import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ujian/controller/cart_controller.dart';
import 'package:ujian/controller/listmakanan_controller.dart';
import 'package:ujian/routes.dart';
import 'package:ujian/components/food_image.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ListMakananController controller = Get.put(ListMakananController());
  final CartController cart = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Makanan")),
      body: Obx(
        () => ListView.builder(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 90),
          itemCount: controller.listMakanan.length,
          itemBuilder: (context, index) {
            final makanan = controller.listMakanan[index];
            final qty = cart.qtyOf(makanan.id);
            return InkWell(
              onTap: () =>
                  Get.toNamed(Routes.detailMakananPage, arguments: makanan),
              child: Card(
                color: Colors.white,
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(children: [
                    FoodImage(
                        url: makanan.gambarMakanan,
                        height: 80,
                        width: 80,
                        radius: 8),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(makanan.namaMakanan,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 2),
                          Row(children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 14),
                            Text(" ${makanan.ratingMakanan}",
                                style: const TextStyle(fontSize: 12)),
                          ]),
                          const SizedBox(height: 4),
                          Text(rupiah(makanan.hargaMakanan),
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.green)),
                        ],
                      ),
                    ),
                  
                    qty == 0
                        ? IconButton.filled(
                            onPressed: () => cart.tambah(makanan),
                            style: IconButton.styleFrom(
                                backgroundColor: Colors.green),
                            icon: const Icon(Icons.add),
                          )
                        : Row(children: [
                            IconButton(
                                onPressed: () => cart.kurang(makanan),
                                icon: const Icon(Icons.remove_circle_outline)),
                            Text("$qty"),
                            IconButton(
                                onPressed: () => cart.tambah(makanan),
                                icon: const Icon(Icons.add_circle,
                                    color: Colors.green)),
                          ]),
                  ]),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Obx(() {
        if (cart.items.isEmpty) return const SizedBox.shrink();
        return FloatingActionButton.extended(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          onPressed: () => Get.toNamed(Routes.cartPage),
          icon: const Icon(Icons.shopping_basket),
          label: Text(
              "${cart.totalItem} item • ${rupiah(cart.subtotal)}  Lihat Keranjang"),
        );
      }),
    );
  }
}