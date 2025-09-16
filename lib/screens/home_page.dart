import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_toku_app/components/category_section.dart';
import 'package:my_toku_app/screens/colors_page.dart';
import 'package:my_toku_app/screens/family_members_page.dart';
import 'package:my_toku_app/screens/numbers_page.dart';
import 'package:my_toku_app/screens/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFF4D9),
      appBar: AppBar(
        backgroundColor: const Color(0xff46322B),
        title: Text(
          'Toku',
          style: GoogleFonts.poppins(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          CategorySection(
            backGroundColor: const Color(0xffEF9235),
            title: 'Numbers',
            changeScreen: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NumbersPage()),
              );
            },
          ),
          CategorySection(
            backGroundColor: const Color(0xff528032),
            title: 'Family Members',
            changeScreen: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FamilyMembersPage()),
              );
            },
          ),
          CategorySection(
            backGroundColor: const Color(0xff7C40A1),
            title: 'Colors',
            changeScreen: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ColorsPage()),
              );
            },
          ),
          CategorySection(
            backGroundColor: const Color(0xff46A5CA),
            title: 'Phrases',
            changeScreen: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PhrasesPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
