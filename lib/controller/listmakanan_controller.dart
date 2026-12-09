import 'package:get/get.dart';
import 'package:ujian/models/makanan_model.dart';

class ListMakananController extends GetxController {
  final listMakanan = <Makananmodel>[
    Makananmodel(
      id: 1,
      namaMakanan: "Nasi Goreng",
      hargaMakanan: 20000,
      gambarMakanan:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpnhcPtut84-ETXVFCYi6b7Ok0jFZEt1FZGWkVXFayG5Sdr_u1075pT8E&s=10",
      ratingMakanan: "4.5",
      deskripsiMakanan:
          "Nasi goreng bumbu rempah dengan telur, suwiran ayam, dan kerupuk.",
    ),
    Makananmodel(
      id: 2,
      namaMakanan: "Sate Ayam",
      hargaMakanan: 25000,
      gambarMakanan:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNEMI0GkksC9M2dceDmWHxu3iOWS2F85xbWeEO0BGN1Njl-LYM1LXzOqU&s=10",
      ratingMakanan: "4.6",
      deskripsiMakanan:
          "10 tusuk sate ayam dengan bumbu kacang kental, disajikan dengan lontong.",
    ),
    Makananmodel(
      id: 3,
      namaMakanan: "Mie Goreng",
      hargaMakanan: 18000,
      gambarMakanan:
          "https://cdn-jpr.jawapos.com/images/14/2025/07/26/mie-goreng-seafood-3424980525.jpg",
      ratingMakanan: "4.4",
      deskripsiMakanan:
          "Mie goreng kecap dengan telur, sayuran, dan irisan ayam.",
    ),
    Makananmodel(
      id: 4,
      namaMakanan: "Es Teh",
      hargaMakanan: 5000,
      gambarMakanan:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZsxYSonguEi_--hcotTQdMVBj78jJtfVt1uVQfZR2SQ&s=10",
      ratingMakanan: "4.5",
      deskripsiMakanan: "Teh manis dingin segar dengan es batu.",
    ),
    Makananmodel(
      id: 5,
      namaMakanan: "Es Jeruk",
      hargaMakanan: 7000,
      gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhbyCvyTGx9wQku3HYww3DUfwF6qi1SebKhNynTuKmBsZ2d_i7bnn2HeU&s=10",
      ratingMakanan: "4.3",
      deskripsiMakanan: "Perasan jeruk segar dengan es batu, asam-manis.",
    ),
  ].obs;
}