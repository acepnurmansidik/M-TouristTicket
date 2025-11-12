// lib/models/tourist_data.dart

/// Model data untuk tiket atau wisatawan.
class TouristData {
  final String title;
  final String slug;
  final bool isWeekend;
  final int price;

  const TouristData({
    required this.title,
    required this.slug,
    required this.isWeekend,
    required this.price,
  });
}

const List<TouristData> ticketsData = [
  TouristData(
    title: "Dewasa",
    slug: "adult",
    isWeekend: true,
    price: 10000,
  ),
  TouristData(
    title: "Anak-anak",
    slug: "children",
    isWeekend: true,
    price: 5000,
  ),
  TouristData(
    title: "Dewasa Libur Khusus",
    slug: "adult-holiday",
    isWeekend: false,
    price: 20000,
  ),
  TouristData(
    title: "Anak-anak Libur Khusus",
    slug: "children-holiday",
    isWeekend: false,
    price: 10000,
  ),
  TouristData(
    title: "Mancanegara",
    slug: "international_tourist",
    isWeekend: false,
    price: 20000,
  ),
  TouristData(
    title: "Dispensasi",
    slug: "discount",
    isWeekend: false,
    price: 0,
  ),
];
