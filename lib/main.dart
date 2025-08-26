import 'package:flutter/material.dart';
import 'package:flutter_dersleri_bolum2/ana_sayfa.dart';
import 'package:flutter_dersleri_bolum2/arama.dart';
import 'package:flutter_dersleri_bolum2/drawer_widget.dart';
import 'package:flutter_dersleri_bolum2/kisisel_font_kullanimi.dart';
import 'package:flutter_dersleri_bolum2/page_view_ornek.dart';
import 'package:flutter_dersleri_bolum2/tab_sayfasi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primaryColor: Colors.orange
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int secilenMenuItemIndex = 0;
  late List<Widget> tumSayfalar;
  late AnaSayfa anaSayfa;
  late Arama arama;
  late PageViewOrnek pageViewOrnek;

  var keyAnaSayfa = PageStorageKey("key_ana_sayfa");
  var keyAramaSayfasi = PageStorageKey("key_arama_sayfa");

  @override
  void initState() {
    super.initState();
    anaSayfa = AnaSayfa(keyAnaSayfa);
    arama = Arama(keyAramaSayfasi);
    pageViewOrnek = PageViewOrnek();
    tumSayfalar = [anaSayfa, arama, pageViewOrnek];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerWidget(),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: secilenMenuItemIndex <= tumSayfalar.length-1 ? tumSayfalar[secilenMenuItemIndex] : tumSayfalar[0],
      bottomNavigationBar: buildBottomNavigationBar(),
    );
  }

  BottomNavigationBar buildBottomNavigationBar() {
    return BottomNavigationBar(items: <BottomNavigationBarItem>[
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Ana Sayfa", backgroundColor: Colors.amber),
      BottomNavigationBarItem(icon: Icon(Icons.search), label: "Ara", backgroundColor: Colors.red),
      BottomNavigationBarItem(icon: Icon(Icons.add), label: "Ekle", backgroundColor: Colors.tealAccent.shade400),
      BottomNavigationBarItem(icon: Icon(Icons.account_box), label: "Profil", backgroundColor: Colors.brown),
    ], type: BottomNavigationBarType.fixed,
      currentIndex: secilenMenuItemIndex,
      backgroundColor: Colors.cyanAccent,
      selectedItemColor: Colors.orange,
      onTap: (secilenIndex){
        setState(() {
          secilenMenuItemIndex = secilenIndex;
          if(secilenIndex == 3){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>TabSayfasi())).then((bb){
              secilenMenuItemIndex = 0;
            });
          }
        });
      });
  }
}