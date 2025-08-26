import 'package:flutter/material.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text("Berkay Danış"),
            accountEmail: Text("berkay.danis@hotmail.com"),
            currentAccountPicture: Image.network(
              "https://m.media-amazon.com/images/I/71doVT6vBbL._UF1000,1000_QL80_.jpg",
            ),
            otherAccountsPictures: <Widget>[
              CircleAvatar(backgroundColor: Colors.grey, child: Text("FBD")),
              CircleAvatar(backgroundColor: Colors.blue, child: Text("BD")),
            ],
          ),
          Expanded(
            child: ListView(
              children: <Widget>[
                ListTile(leading: Icon(Icons.home),title: Text("Ana Sayfa"),trailing: Icon(Icons.chevron_right)),
                ListTile(leading: Icon(Icons.search),title: Text("Ara"),trailing: Icon(Icons.chevron_right)),
                ListTile(leading: Icon(Icons.account_circle),title: Text("Profil"),trailing: Icon(Icons.chevron_right)),
                Divider(),
                InkWell(
                  onTap: (){},
                  splashColor: Colors.cyan,
                  child: ListTile(leading: Icon(Icons.home),title: Text("Ana Sayfa"),trailing: Icon(Icons.chevron_right)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
