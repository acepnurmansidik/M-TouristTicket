// ignore_for_file: must_be_immutable

import 'package:eticket_wisata/theme.dart';
import 'package:eticket_wisata/utils/config.dart';
import 'package:eticket_wisata/utils/others.dart';
import 'package:flutter/material.dart';

class TicketItem extends StatelessWidget {
  TouristData data;
  bool isSelected;
  Function() onPressed;

  TicketItem({
    super.key,
    required this.data,
    required this.onPressed,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        // padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? kPrimaryV2Color : kBaseColors,
            width: 2,
          ),
          color: kBaseColors,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              spreadRadius: .5,
              blurRadius: 15,
            ),
          ],
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomRight,
              child: Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/${data.slug}.png'),
                    opacity: .15,
                    colorFilter: ColorFilter.mode(
                      isSelected ? kPrimaryV2Color : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.all(18),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      data.title,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      formatRupiah(isWeekend(data)),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: medium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
