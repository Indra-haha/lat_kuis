import '../utils/currency.dart';

/// Model satu menu di daftar.
class Menu {
  const Menu({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.image,
  });

  final int id;
  final String name;
  final String category;
  final String description;
  final int price;
  final String image;

  /// Harga yang sudah diformat, misalnya `Rp 12.000`.
  String get formattedPrice => formatRupiah(price);
}
