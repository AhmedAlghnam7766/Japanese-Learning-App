import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_toku_app/models/item.dart';

class ItemList extends StatelessWidget {
  const ItemList({super.key, required this.itemModel, required this.color});
  final ItemModel itemModel;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      color: color,
      child: Row(
        children: [
          Container(
            color: const Color(0xffFFF4D9),
            child: itemModel.image == Null
                ? const SizedBox()
                : Image.asset(itemModel.image!),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  itemModel.jpName,
                  style: GoogleFonts.mPlusRounded1c(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                Text(
                  itemModel.enName,
                  style: GoogleFonts.roboto(fontSize: 18, color: Colors.white),
                ),
              ],
            ),
          ),

          const Spacer(flex: 1),

          IconButton(
            onPressed: () {
              itemModel.playSound();
            },
            icon: const Icon(Icons.play_arrow, color: Colors.white, size: 32),
          ),

          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
