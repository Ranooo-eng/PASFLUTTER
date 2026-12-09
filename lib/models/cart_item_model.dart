import 'package:ujian/models/makanan_model.dart';

class CartItem {
  final Makananmodel makanan;
  int qty;

  CartItem({required this.makanan, this.qty = 1});

  int get total => makanan.hargaMakanan * qty;
}