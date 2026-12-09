import 'package:get/get.dart';
import 'package:ujian/models/cart_item_model.dart';
import 'package:ujian/models/makanan_model.dart';

String rupiah(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return 'Rp $b';
}

class CartController extends GetxController {
  static const int ppnPersen = 5;


  static const List<List<int>> tierDiskon = [
    [100000, 15], 
    [50000, 10], 
    [30000, 5], 
  ];

  final items = <CartItem>[].obs;

  int get totalItem => items.fold(0, (s, i) => s + i.qty);
  int get subtotal => items.fold(0, (s, i) => s + i.total);

  int get diskonPersen {
    for (final t in tierDiskon) {
      if (subtotal >= t[0]) return t[1];
    }
    return 0;
  }

 int get nominalPpn => (subtotal * ppnPersen / 100).round();
int get nominalDiskon => (subtotal * diskonPersen / 100).round();
int get totalBayar => subtotal + nominalPpn - nominalDiskon;

  String? get hintDiskon {
    final s = subtotal;
    for (final t in tierDiskon.reversed) {
      if (s < t[0]) {
        return "Tambah ${rupiah(t[0] - s)} lagi untuk diskon ${t[1]}%";
      }
    }
    return null;
  }

  int qtyOf(int id) {
    final i = items.indexWhere((e) => e.makanan.id == id);
    return i == -1 ? 0 : items[i].qty;
  }

  void tambah(Makananmodel m, {int qty = 1}) {
    final i = items.indexWhere((e) => e.makanan.id == m.id);
    if (i == -1) {
      items.add(CartItem(makanan: m, qty: qty));
    } else {
      items[i].qty += qty;
      items.refresh();
    }
  }

  void kurang(Makananmodel m) {
    final i = items.indexWhere((e) => e.makanan.id == m.id);
    if (i == -1) return;
    if (items[i].qty <= 1) {
      items.removeAt(i);
    } else {
      items[i].qty--;
      items.refresh();
    }
  }

  void hapus(Makananmodel m) {
    items.removeWhere((e) => e.makanan.id == m.id);
  }

  void kosongkan() => items.clear();
}