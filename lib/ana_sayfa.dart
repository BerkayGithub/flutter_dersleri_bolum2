import 'package:flutter/material.dart';

import 'models/veri.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa(Key k) : super(key: k);

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  late List<Veri> tumVeriler;

  @override
  void initState() {
    super.initState();
    tumVeriler = [
      Veri("Biz kimiz?", false, "Biz kimiz içeriği burada olacak."),
      Veri("Biz neredeyiz?", false, "Biz neredeyiz içeriği burada olacak."),
      Veri("Misyonumuz", false, "Biz kimiz içeriği burada olacak."),
      Veri("Vizyonumuz", false, "Biz kimiz içeriği burada olacak."),
      Veri("İletişim", false, "Biz kimiz içeriği burada olacak."),
      Veri("İletişim", false, "Biz kimiz içeriği burada olacak."),
      Veri("İletişim", false, "Biz kimiz içeriği burada olacak."),
      Veri("İletişim", false, "Biz kimiz içeriği burada olacak."),
      Veri("Biz kimiz?", false, "Biz kimiz içeriği burada olacak."),
      Veri("Biz kimiz?", false, "Biz kimiz içeriği burada olacak."),
      Veri("Biz kimiz?", false, "Biz kimiz içeriği burada olacak."),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return ExpansionTile(
          key: PageStorageKey("$index"),
          title: Text(tumVeriler[index].baslik),
          initiallyExpanded: tumVeriler[index].extended,
          children: <Widget>[
            Container(
              color: index % 2 == 0
                  ? Colors.red.shade200
                  : Colors.yellow.shade300,
              height: 100,
              width: double.infinity,
              child: Text(tumVeriler[index].icerik),
            ),
          ],
        );
      },
      itemCount: tumVeriler.length,
    );
  }
}
