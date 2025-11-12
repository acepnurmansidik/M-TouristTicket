class TransactionModel {
  final String title;
  final String slug;
  final int qty;

  TransactionModel({
    required this.title,
    required this.slug,
    required this.qty,
  });

  factory TransactionModel.fromJSON(Map<String, dynamic> json) {
    return TransactionModel(
      title: json['title'],
      slug: json['slug'],
      qty: json['qty'],
    );
  }
}
