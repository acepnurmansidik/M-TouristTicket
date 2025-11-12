import 'package:eticket_wisata/components/ticket_item.dart';
import 'package:eticket_wisata/cubit/transactions_cubit.dart';
import 'package:eticket_wisata/models/transaction_model.dart';
import 'package:eticket_wisata/theme.dart';
import 'package:eticket_wisata/utils/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBaseColors,
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Bagian kiri: grid 3 kolom berisi 3 kotak
          Container(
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
                            qty: ticketsData[index].price,
                          ),
                        );

                    print(context.read<TransactionsCubit>().state);
                  },
                );
              }),
            ),
          ),

          // Bagian kanan
          const Center(
            child: Text(
              "RIGHT PAGE",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
