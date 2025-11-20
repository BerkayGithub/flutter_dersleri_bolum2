# flutter_dersleri_bolum2

A new Flutter project.

## Getting Started

## BottomNavigationBar

A material widget that's displayed at the bottom of an app for selecting among a small number of views, typically between three and five.

main.dart

    @override
    Widget build(BuildContext context) {
      return Scaffold(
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

## ExpansionTile

A single-line ListTile with an expansion arrow icon that expands or collapses the tile to reveal or hide the children.

anasayfa.dart

    late List<Veri> tumVeriler;
    @override
    void initState() {
      super.initState();
      tumVeriler = [
        Veri("Biz kimiz?", false, "Biz kimiz içeriği burada olacak."),
        Veri("Biz neredeyiz?", false, "Biz neredeyiz içeriği burada olacak."),
        Veri("Misyonumuz", false, "Biz kimiz içeriği burada olacak."),
        Veri("İletişim", false, "Biz kimiz içeriği burada olacak."),
        Veri("Biz kimiz?", false, "Biz kimiz içeriği burada olacak."),
      ];
    }
    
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

## PageView
A scrollable list that works page by page.

Each child of a page view is forced to be the same size as the viewport.

You can use a PageController to control which page is visible in the view. In addition to being able to control the pixel offset of the content inside the PageView, a PageController also lets you control the offset in terms of pages, which are increments of the viewport size.

page_view_ornek.dart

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

## TabBarView
A page view that displays the widget which corresponds to the currently selected tab.
This widget is typically used in conjunction with a TabBar.
If a TabController is not provided, then there must be a DefaultTabController ancestor.

tab_sayfasi.dart

    class _TabSayfasiState extends State<TabSayfasi> with SingleTickerProviderStateMixin {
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

## Drawer

A Material Design panel that slides in horizontally from the edge of a Scaffold to show navigation links in an application. Drawers are typically used with the Scaffold.drawer property. The child of the drawer is usually a ListView whose first child is a DrawerHeader that displays status information about the current user. The remaining drawer children are often constructed with ListTiles, often concluding with an AboutListTile.

drawer_widget.dart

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

main.class

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        drawer: DrawerWidget(),

## Fonts

Although Android and iOS offer high quality system fonts, designers want support for custom fonts. You might have a custom-built font from a designer, or perhaps you downloaded a font from Google Fonts.

To work with a font, import its font files into your Flutter project. -> assets/fonts/PlaywriteCA-VariableFont_wght.ttf

pubspec.yaml

    flutter:
      assets:
        - assets/fonts/

kisisel_font_kullanimi.dart

    Text(
        "Kişisel font kullanımı",
        style: TextStyle(
          fontFamily: "Elyazisi",
          fontSize: 30,
          fontWeight: FontWeight.w900,
        ),
      ),
