import 'package:bloc/bloc.dart';
import 'package:eticket_wisata/models/transaction_model.dart';

class TransactionsCubit extends Cubit<List<TransactionModel>> {
  TransactionsCubit() : super([]);

  /// Mengubah qty transaksi berdasarkan slug
  void incrementQty(TransactionModel data) {
    // Salin state lama agar tetap immutable
    final newList = List<TransactionModel>.from(state);

    // Cek apakah item sudah ada di daftar
    final index = newList.indexWhere((item) => item.slug == data.slug);

    final current = newList[index];
    newList[index] = TransactionModel(
      title: current.title,
      slug: current.slug,
      qty: current.qty + 1,
      price: current.price,
    );

    // Emit list baru ke state Cubit
    emit(newList);
  }

  /// Mengubah qty transaksi berdasarkan slug
  void decrementQty(TransactionModel data) {
    // Salin state lama agar tetap immutable
    final newList = List<TransactionModel>.from(state);

    // Cek apakah item sudah ada di daftar
    final index = newList.indexWhere((item) => item.slug == data.slug);

    if (newList[index].qty == 1) {
      return emit(newList);
    }
    final current = newList[index];
    newList[index] = TransactionModel(
      title: current.title,
      slug: current.slug,
      qty: current.qty - 1,
      price: current.price,
    );

    // Emit list baru ke state Cubit
    emit(newList);
  }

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

  /// Menghapus semua transaksi
  void clearTransactions() {
    emit([]);
  }
}
