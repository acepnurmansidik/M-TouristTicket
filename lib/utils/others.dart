import 'package:eticket_wisata/utils/config.dart';
import 'package:intl/intl.dart';

formatRupiah(int nominal) {
  return NumberFormat.currency(decimalDigits: 0, symbol: 'Rp. ')
      .format(nominal);
}

isWeekend(TouristData ticketsData) {
  final now = DateTime.now();
  final isWeekend =
      now.weekday == DateTime.saturday || now.weekday == DateTime.sunday;

  final price =
      isWeekend && ticketsData.isWeekend && ticketsData.slug == "adult"
          ? 15000
          : isWeekend && ticketsData.isWeekend && ticketsData.slug == "children"
              ? 7000
              : ticketsData.price;

  return price;
}
