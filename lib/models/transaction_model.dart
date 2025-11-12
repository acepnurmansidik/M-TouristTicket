class TransactionModel {
  final String title;
  final String slug;
  final int qty;
  final int price;

  TransactionModel({
    required this.title,
    required this.slug,
    required this.qty,
    required this.price,
  });

  factory TransactionModel.fromJSON(Map<String, dynamic> json) {
    return TransactionModel(
      title: json['title'],
      slug: json['slug'],
      qty: json['qty'],
      price: json['price'],
    );
  }
}
