import 'package:flutter/material.dart';

class PageViewOrnek extends StatefulWidget {
  const PageViewOrnek({super.key});

  @override
  State<PageViewOrnek> createState() => _PageViewOrnekState();
}

class _PageViewOrnekState extends State<PageViewOrnek> {

  var myController = PageController(initialPage: 0, keepPage: true, viewportFraction: 1);
  bool yatayEksen = true;
  bool pageSnap = true;
  bool reverSira = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
            scrollDirection: yatayEksen == true ? Axis.horizontal : Axis.vertical,
            reverse: reverSira,
            controller: myController,
            pageSnapping: pageSnap,
            onPageChanged: (index){
              print("on page changed gelen index $index");
            },
            children: <Widget>[
              Container(
                width: double.infinity,
                height: 300,
                color: Colors.indigo.shade300,
                child: Center(child: Text("Sayfa 0", style: TextStyle(fontSize: 30),),),
              ),
              Container(
                width: double.infinity,
                height: 300,
                color: Colors.lime.shade300,
                child: Center(child: Text("Sayfa 1", style: TextStyle(fontSize: 30),),),
              ),
              Container(
                width: double.infinity,
                height: 300,
                color: Colors.brown.shade300,
                child: Center(child: Text("Sayfa 2", style: TextStyle(fontSize: 30),),),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            height: 300,
            color: Colors.brown,
            child: Column(
              children: [
                Row(children: [
                  Text("Yatay eksende çalış"),
                  Checkbox(value: yatayEksen, onChanged: (b){
                    setState(() {
                      yatayEksen = b!;
                    });
                  })
                ],
                ),
                Row(children: [
                  Text("Page snapping çalışsın"),
                  Checkbox(value: pageSnap, onChanged: (b){
                    setState(() {
                      pageSnap = b!;
                    });
                  })
                ],
                ),
                Row(children: [
                  Text("Reverse yap"),
                  Checkbox(value: reverSira, onChanged: (b){
                    setState(() {
                      reverSira = b!;
                    });
                  })
                ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
