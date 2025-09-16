import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_toku_app/components/item_list.dart';
import 'package:my_toku_app/models/item.dart';

class FamilyMembersPage extends StatelessWidget {
  FamilyMembersPage({super.key});
  final List<ItemModel> familyMembersModels = [
    const ItemModel(
      image: 'assets/images/family_members/family_father.png',
      audio: 'sounds/family_members/father.wav',
      enName: 'Father',
      jpName: 'Chichioya',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_mother.png',
      audio: 'sounds/family_members/mother.wav',
      enName: 'Mother',
      jpName: 'Hahaoya',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_son.png',
      audio: 'sounds/family_members/son.wav',
      enName: 'Son',
      jpName: 'Musuko',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_daughter.png',
      audio: 'sounds/family_members/daughter.wav',
      enName: 'Daughter',
      jpName: 'Musume',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_grandfather.png',
      audio: 'sounds/family_members/grandfather.wav',
      enName: 'Grandfather',
      jpName: 'Ojiisan',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_grandmother.png',
      audio: 'sounds/family_members/grandmother.wav',
      enName: 'Grandmother',
      jpName: 'Obaasan',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_older_brother.png',
      audio: 'sounds/family_members/older_brother.wav',
      enName: 'Older Brother',
      jpName: 'Onii-san',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_older_sister.png',
      audio: 'sounds/family_members/older_sister.wav',
      enName: 'Older Sister',
      jpName: 'Onee-san',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_younger_brother.png',
      audio: 'sounds/family_members/younger_brother.wav',
      enName: 'Younger Brother',
      jpName: 'Otouto',
    ),
    const ItemModel(
      image: 'assets/images/family_members/family_younger_sister.png',
      audio: 'sounds/family_members/younger_sister.wav',
      enName: 'Younger Sister',
      jpName: 'Imouto',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: const Color(0xff46322B),
        title: Text(
          'Family Members',
          style: GoogleFonts.poppins(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        itemCount: familyMembersModels.length,
        itemBuilder: (context, index) {
          return ItemList(
            itemModel: familyMembersModels[index],
            color: const Color(0xff528032),
          );
        },
      ),
    );
  }
}
