import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_toku_app/components/item_list.dart';
import 'package:my_toku_app/models/item.dart';

class NumbersPage extends StatelessWidget {
  NumbersPage({super.key});
  final List<ItemModel> numberModels = [
    const ItemModel(
      image: 'assets/images/numbers/number_one.png',
      audio: 'sounds/numbers/number_one_sound.mp3',
      enName: 'One',
      jpName: 'Ichi',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_two.png',
      audio: 'sounds/numbers/number_two_sound.mp3',
      enName: 'Two',
      jpName: 'Ni',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_three.png',
      audio: 'sounds/numbers/number_three_sound.mp3',
      enName: 'Three',
      jpName: 'San',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_four.png',
      audio: 'sounds/numbers/number_four_sound.mp3',
      enName: 'Four',
      jpName: 'Shi',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_five.png',
      audio: 'sounds/numbers/number_five_sound.mp3',
      enName: 'Five',
      jpName: 'Go',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_six.png',
      audio: 'sounds/numbers/number_six_sound.mp3',
      enName: 'Six',
      jpName: 'Roku',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_seven.png',
      audio: 'sounds/numbers/number_seven_sound.mp3',
      enName: 'Seven',
      jpName: 'Shichi',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_eight.png',
      audio: 'sounds/numbers/number_eight_sound.mp3',
      enName: 'Eight',
      jpName: 'Hachi',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_nine.png',
      audio: 'sounds/numbers/number_nine_sound.mp3',
      enName: 'Nine',
      jpName: 'Kyuu',
    ),
    const ItemModel(
      image: 'assets/images/numbers/number_ten.png',
      audio: 'sounds/numbers/number_ten_sound.mp3',
      enName: 'Ten',
      jpName: 'Juu',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: const Color(0xff46322B),
        title: Text(
          'Numbers',
          style: GoogleFonts.poppins(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        itemCount: numberModels.length,
        itemBuilder: (context, index) {
          return ItemList(
            itemModel: numberModels[index],
            color: const Color(0xffEF9235),
          );
        },
      ),
    );
  }
}
