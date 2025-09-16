import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_toku_app/components/item_list.dart';
import 'package:my_toku_app/models/item.dart';

class ColorsPage extends StatelessWidget {
  ColorsPage({super.key});
  final List<ItemModel> colorsModels = [
    const ItemModel(
      image: 'assets/images/colors/color_black.png',
      audio: 'sounds/colors/black.wav',
      enName: 'Black',
      jpName: 'Kuro',
    ),
    const ItemModel(
      image: 'assets/images/colors/color_brown.png',
      audio: 'sounds/colors/brown.wav',
      enName: 'Brown',
      jpName: 'Chairo',
    ),
    const ItemModel(
      image: 'assets/images/colors/color_red.png',
      audio: 'sounds/colors/red.wav',
      enName: 'Red',
      jpName: 'Aka',
    ),
    const ItemModel(
      image: 'assets/images/colors/color_green.png',
      audio: 'sounds/colors/green.wav',
      enName: 'Green',
      jpName: 'Midori',
    ),
    const ItemModel(
      image: 'assets/images/colors/color_gray.png',
      audio: 'sounds/colors/gray.wav',
      enName: 'Gray',
      jpName: 'Haiiro',
    ),
    const ItemModel(
      image: 'assets/images/colors/color_white.png',
      audio: 'sounds/colors/white.wav',
      enName: 'White',
      jpName: 'Shiro',
    ),
    const ItemModel(
      image: 'assets/images/colors/color_dusty_yellow.png',
      audio: 'sounds/colors/dusty_yellow.wav',
      enName: 'Dusty Yellow',
      jpName: 'Kiiro',
    ),
    const ItemModel(
      image: 'assets/images/colors/yellow.png',
      audio: 'sounds/colors/yellow.wav',
      enName: 'Yellow',
      jpName: 'Kiiro',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: const Color(0xff46322B),
        title: Text(
          'Colors',
          style: GoogleFonts.poppins(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        itemCount: colorsModels.length,
        itemBuilder: (context, index) {
          return ItemList(
            itemModel: colorsModels[index],
            color: const Color(0xff7C40A1),
          );
        },
      ),
    );
  }
}
