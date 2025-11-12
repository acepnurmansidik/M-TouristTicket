// ignore_for_file: unused_local_variable

import 'package:esc_pos_bluetooth/esc_pos_bluetooth.dart';
import 'package:esc_pos_utils/esc_pos_utils.dart';
import 'package:eticket_wisata/components/invoice_item.dart';
import 'package:eticket_wisata/components/ticket_item.dart';
import 'package:eticket_wisata/cubit/transactions_cubit.dart';
import 'package:eticket_wisata/models/transaction_model.dart';
import 'package:eticket_wisata/theme.dart';
import 'package:eticket_wisata/utils/config.dart';
import 'package:eticket_wisata/utils/others.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final printerManager = PrinterBluetoothManager();
  bool isShowModal = false;
  bool statusModal = false;
  String messageModal = "";

  Future<void> printInvoice(List<TransactionModel> transactions) async {
    printerManager.startScan(const Duration(seconds: 2));
    PrinterBluetooth? selectedPrinter;

    printerManager.scanResults.listen((printers) {
      for (var printer in printers) {
        if (printer.name == "VSC TM-58AC") {
          selectedPrinter = printer;
        }
      }
    });

    await Future.delayed(const Duration(seconds: 3));
    printerManager.stopScan();

    if (selectedPrinter == null) {
      // print("Printer tidak ditemukan");
      setState(() {
        messageModal = "Printer tidak ditemukan";
        isShowModal = true;
        statusModal = false;
      });
      return;
    }

    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);
    var bytes = <int>[];

    // ==== HEADER ====
    bytes += generator.text('TIKET MASUK',
        styles: const PosStyles(align: PosAlign.center, bold: true));
    bytes += generator.text('Situ Bagendit',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.hr();

    // ==== DETAIL TRANSAKSI ====
    final now = DateTime.now();
    final formattedDate =
        "${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year.toString().substring(2)} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
    bytes += generator.text('Waktu : $formattedDate');
    bytes += generator.text('Operator : Loket 3');
    bytes += generator.hr();

    // ambil data tiket dari list (anggap hanya 1 tiket)
    for (var item in transactions) {
      bytes += generator.text('Tiket : ${item.title}');
      bytes += generator.text('Harga : ${formatRupiah(item.price)}');
      bytes += generator.text('Berlaku untuk : ${item.qty} orang');
    }

    bytes += generator.hr();

    // ==== FOOTER ====
    bytes += generator.text(
      'Dinas Pariwisata dan\nKebudayaan Garut',
      styles: const PosStyles(align: PosAlign.center),
    );

    // Tambahkan QR Code (opsional)
    bytes += generator.qrcode('https://garutkab.go.id', size: QRSize.Size4);

    bytes += generator.text('Terimakasih atas Kunjungan Anda',
        styles: const PosStyles(align: PosAlign.center));

    bytes += generator.feed(2);
    bytes += generator.cut();

    // ==== KIRIM KE PRINTER ====
    printerManager.selectPrinter(selectedPrinter!);
    final result = await printerManager.printTicket(bytes);

    // print("Hasil print: $result");
    setState(() {
      statusModal = true;
      messageModal = "Transaksi berhasil";
      isShowModal = true;
    });
  }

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
      body: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Bagian kiri: grid 3 kolom berisi 3 kotak
              _sectionItems(),
              // Bagian kanan
              _sectionInvoice(context),
            ],
          ),
          if (isShowModal) _showModal()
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
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 10,
                bottom: 30,
              ),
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
                  GestureDetector(
                    onTap: () {
                      printInvoice(context.read<TransactionsCubit>().state);
                    },
                    child: Container(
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

  Widget _showModal() {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      color: kGreyColor.withOpacity(.5),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          height: MediaQuery.of(context).size.height / 2.3,
          width: MediaQuery.of(context).size.width / 2.5,
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Lottie.asset(
                "assets/animations/${statusModal ? "success" : "failed"}.json",
                repeat: false,
                width: 180,
              ),
              Text(
                messageModal,
                style: blackTextStyle.copyWith(
                  fontSize: 24,
                  fontWeight: medium,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    messageModal = "";
                    isShowModal = false;
                    statusModal = false;
                  });
                },
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    width: 150,
                    margin: const EdgeInsets.only(top: 20),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: kGreyColor.withOpacity(.3),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      "Close",
                      style: greyTextStyle.copyWith(
                        fontSize: 24,
                        fontWeight: medium,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
