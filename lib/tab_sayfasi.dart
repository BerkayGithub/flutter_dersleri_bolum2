import 'package:flutter/material.dart';

class TabSayfasi extends StatefulWidget {
  const TabSayfasi({super.key});

  @override
  State<TabSayfasi> createState() => _TabSayfasiState();
}

class _TabSayfasiState extends State<TabSayfasi>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tab Kullanimi"), bottom: tabBarim()),
      body: TabBarView(controller: tabController,
          children: [
        Container(
          color: Colors.red,
          child: Center(child: Text("Tab BAR 1")),
        ),
        Container(
          color: Colors.blue,
          child: Center(child: Text("Tab BAR 2")),
        ),
        Container(
          color: Colors.green,
          child: Center(child: Text("Tab BAR 3")),
        ),
      ]),
    );
  }

  TabBar tabBarim() {
    return TabBar(
      tabs: [
        Tab(icon: Icon(Icons.keyboard), text: "Tab 1"),
        Tab(icon: Icon(Icons.lock), text: "Tab 2"),
        Tab(icon: Icon(Icons.add_box), text: "Tab 3"),
      ],
      controller: tabController,
    );
  }
}
