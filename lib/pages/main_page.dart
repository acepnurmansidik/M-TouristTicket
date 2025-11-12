import 'package:eticket_wisata/components/invoice_item.dart';
import 'package:eticket_wisata/components/ticket_item.dart';
import 'package:eticket_wisata/cubit/transactions_cubit.dart';
import 'package:eticket_wisata/models/transaction_model.dart';
import 'package:eticket_wisata/theme.dart';
import 'package:eticket_wisata/utils/config.dart';
import 'package:eticket_wisata/utils/others.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int getTotalPrice() {
    int total = 0;

    for (var everyItem in context.watch<TransactionsCubit>().state) {
      total += everyItem.qty * everyItem.price;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBaseColors,
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Bagian kiri: grid 3 kolom berisi 3 kotak
          _sectionItems(),
          // Bagian kanan
          _sectionInvoice(context),
        ],
      ),
    );
  }

  Widget _sectionItems() {
    return Container(
      width: MediaQuery.of(context).size.width /
          1.8, // atur lebar sesuai kebutuhan
      height: MediaQuery.of(context).size.height,
      padding: const EdgeInsets.all(30),
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.grey),
        ),
      ),
      child: GridView.count(
        crossAxisCount: 3, // jumlah kolom
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        childAspectRatio: 1.3,
        children: List.generate(6, (index) {
          return TicketItem(
            data: ticketsData[index],
            isSelected: context
                .watch<TransactionsCubit>()
                .state
                .any((item) => item.slug == ticketsData[index].slug),
            onPressed: () {
              context.read<TransactionsCubit>().setTransaction(
                    TransactionModel(
                      title: ticketsData[index].title,
                      slug: ticketsData[index].slug,
                      qty: 1,
                      price: isWeekend(ticketsData[index]),
                    ),
                  );
            },
          );
        }),
      ),
    );
  }

  Widget _sectionInvoice(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2.25,
      height: MediaQuery.of(context).size.height, // pastikan punya tinggi
      child: Stack(
        children: [
          // Daftar invoice item (scrollable biar rapi)
          Container(
            margin: const EdgeInsets.only(top: 50),
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                  bottom: 120), // beri ruang agar tidak tertutup tombol
              child: Column(
                children: context
                    .watch<TransactionsCubit>()
                    .state
                    .map((everyItem) => InvoiceItem(data: everyItem))
                    .toList(),
              ),
            ),
          ),

          // Tombol total dan print di bawah
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, -2),
                  )
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: blackTextStyle.copyWith(
                          fontSize: 24,
                          fontWeight: bold,
                        ),
                      ),
                      Text(
                        formatRupiah(getTotalPrice()),
                        style: blackTextStyle.copyWith(
                          fontSize: 28,
                          fontWeight: bold,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 20),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: kPrimaryV2Color,
                    ),
                    child: Text(
                      "Print",
                      style: whiteTextStyle.copyWith(
                        fontSize: 24,
                        fontWeight: medium,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
