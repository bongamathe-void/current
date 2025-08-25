import 'package:current/data/constants.dart';
import 'package:flutter/material.dart';

class TitleCard extends StatelessWidget {
  const TitleCard({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15.0),
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        color: Color.fromRGBO(150, 113, 255, 1.0),
        child: Padding(
          padding: const EdgeInsets.only(top: 15.0, bottom: 15.0, right: 30.0),
          child: Text(title, style: KStyles.sectionTitle,),
        ),
      ),
    );
  }
}