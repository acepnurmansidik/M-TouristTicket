import 'package:bloc/bloc.dart';
import 'package:eticket_wisata/models/transaction_model.dart';

class TransactionsCubit extends Cubit<List<TransactionModel>> {
  TransactionsCubit() : super([]);

  /// Menambah atau menghapus transaksi berdasarkan slug (toggle)
  void setTransaction(TransactionModel data) {
    final existingIndex = state.indexWhere((item) => item.slug == data.slug);

    final newList = List<TransactionModel>.from(state);

    if (existingIndex != -1) {
      // Jika data sudah ada → hapus
      newList.removeAt(existingIndex);
    } else {
      // Jika belum ada → tambahkan
      newList.add(data);
    }

    emit(newList);
  }

  /// Mengubah qty transaksi berdasarkan slug
  void updateQty(String slug, int newQty) {
    final newList = state.map((item) {
      if (item.slug == slug) {
        return TransactionModel(
          title: item.title,
          slug: item.slug,
          qty: newQty,
        );
      }
      return item;
    }).toList();

    emit(newList);
  }

  /// Menghapus semua transaksi
  void clearTransactions() {
    emit([]);
  }
}
