import 'package:flutter/material.dart';

class KisiselFontKullanimi extends StatelessWidget {
  const KisiselFontKullanimi({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            "Kişisel font kullanımı",
            style: TextStyle(
              fontFamily: "Elyazisi",
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
