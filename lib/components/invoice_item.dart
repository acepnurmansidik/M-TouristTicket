// ignore_for_file: must_be_immutable

import 'package:eticket_wisata/cubit/transactions_cubit.dart';
import 'package:eticket_wisata/models/transaction_model.dart';
import 'package:eticket_wisata/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InvoiceItem extends StatefulWidget {
  TransactionModel data;
  InvoiceItem({super.key, required this.data});

  @override
  State<InvoiceItem> createState() => _InvoiceItemState();
}

class _InvoiceItemState extends State<InvoiceItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      // height: 200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.data.title,
            style: blackTextStyle.copyWith(
              fontSize: 24,
              fontWeight: bold,
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  context.read<TransactionsCubit>().decrementQty(widget.data);
                },
                child: Container(
                  height: 40,
                  width: 40,
                  padding: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    border: Border.all(color: kBlackColor, width: 1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.remove,
                    color: kBlackColor,
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  widget.data.qty.toString(),
                  style: blackTextStyle.copyWith(
                    fontSize: 24,
                    fontWeight: medium,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.read<TransactionsCubit>().incrementQty(widget.data);
                },
                child: Container(
                  height: 40,
                  width: 40,
                  padding: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    border: Border.all(color: kBlackColor, width: 1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.add,
                    color: kBlackColor,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
