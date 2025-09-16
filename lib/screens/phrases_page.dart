import 'package:flutter/material.dart';
import 'package:my_toku_app/components/phrases_item_list.dart';
import 'package:my_toku_app/models/item.dart';
import 'package:google_fonts/google_fonts.dart';

class PhrasesPage extends StatelessWidget {
  PhrasesPage({super.key});
  final List<ItemModel> phrasesModels = [
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/how_are_you_feeling.wav',
      enName: 'How are you feeling?',
      jpName: 'Go kibun wa ikagadesu ka?',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/what_is_your_name.wav',
      enName: 'What is your name?',
      jpName: 'Anata no namae wa nan desu ka?',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/where_are_you_going.wav',
      enName: 'Where are you going?',
      jpName: 'Doko ni iku no?',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/are_you_coming.wav',
      enName: 'Are you coming?',
      jpName: 'Kimasu ka?',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/yes_im_coming.wav',
      enName: 'Yes, I\'m coming',
      jpName: 'Hai, ikimasu',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/programming_is_easy.wav',
      enName: 'Programming is easy',
      jpName: 'Puroguramingu wa kantan desu',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/i_love_programming.wav',
      enName: 'I love programming',
      jpName: 'Puroguramingu ga daisuki',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/i_love_anime.wav',
      enName: 'I love anime',
      jpName: 'Anime ga daisuki',
    ),
    const ItemModel(
      image: null,
      audio: 'sounds/phrases/dont_forget_to_subscribe.wav',
      enName: 'Don\'t forget to subscribe',
      jpName: 'Kōdoku o wasurenaide',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: const Color(0xff46322B),
        title: Text(
          'Phrases',
          style: GoogleFonts.poppins(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        itemCount: phrasesModels.length,
        itemBuilder: (context, index) {
          return PhrasesItemList(
            itemModel: phrasesModels[index],
            color: const Color(0xff46A5CA),
          );
        },
      ),
    );
  }
}
