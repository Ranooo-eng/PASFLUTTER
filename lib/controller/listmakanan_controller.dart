import 'package:ujian/models/makanan_model.dart';
import 'package:get/get.dart';


class ListMakananController extends GetxController {
  var listMakanan = <Makananmodel>[
    Makananmodel(
      namaMakanan: "Nasi Goreng Spesial", 
      hargaMakanan: 25000,
      gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpnhcPtut84-ETXVFCYi6b7Ok0jFZEt1FZGWkVXFayG5Sdr_u1075pT8E&s=10",
      ratingMakanan: "4.5",
      deskripsiMakanan: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk."
    ),
    Makananmodel(
      namaMakanan: "Ayam Bakar Madu",
      hargaMakanan: 30000,
      gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQr0Kw8XXF5LmspCPmvVlYzIXmTUCzNYuQai9DYAw6E3DCDdwgFeEnZiqQ&s=10",
      ratingMakanan: "4.0",
      deskripsiMakanan: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan."
    ),
      Makananmodel(
        namaMakanan: "Soto Ayam Madura",
      hargaMakanan: 28000,
      gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQkKG8TFjcD3zr2FGUvYAMoqak9NicE-DGDv4lAlicCwNLMYHoE5iTyOM70&s=10",
      ratingMakanan: "4.2",
      deskripsiMakanan: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental."
    ),
    Makananmodel(
      namaMakanan: "Mie Ayam Bakso",
      hargaMakanan: 20000,
      gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqzCHBnq1BjRxQMoe4erytIk8lUabYHzGTWRvk1gAzzWl0V2HojwKvQMs&s=10",
      ratingMakanan: "4.5",
      deskripsiMakanan: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi."
    ),
    Makananmodel(
      namaMakanan: "Es Teh Manis Jumbo",
      hargaMakanan: 8000,
      gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZsxYSonguEi_--hcotTQdMVBj78jJtfVt1uVQfZR2SQ&s=10",
      ratingMakanan: "4.5",
      deskripsiMakanan: "Minuman teh melati segar dengan gula asli dan es batu kristal."
    ),
  ].obs;
}