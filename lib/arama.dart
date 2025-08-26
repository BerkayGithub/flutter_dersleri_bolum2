import 'package:flutter/material.dart';

class Arama extends StatelessWidget {
  const Arama(Key k) : super(key: k);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemCount: 20,itemExtent: 300,itemBuilder: (context, index){

      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(10),
          color: index%2==1 ? Colors.indigo : Colors.greenAccent,
          child: Center(child: Text((index+1).toString())),
        ),
      );
    });
  }
}
