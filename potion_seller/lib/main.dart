import 'package:flutter/material.dart';
import 'package:potion_seller/pages/profile.dart';
import 'pages/product_detail.dart';

//to do list
//styling
//halaman profile
//halaman detail

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    if (screenWidth < 600) {
      return const MaterialApp(home: Phone());
    } else {
      return const MaterialApp(home: Tablet());
    }
  }
}

class Phone extends StatefulWidget {
  const Phone({super.key});

  @override
  State<Phone> createState() => _PhoneHomeScreen();
}

// untuk layout hp
class _PhoneHomeScreen extends State<Phone> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    PotionCards(),
    Profile()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),

      appBar: AppBar(
        title: Text("Potions"),
        actions: [Icon(Icons.shopping_cart)],
        actionsPadding: EdgeInsets.fromLTRB(0, 0, 25, 0),
        backgroundColor: Color.fromARGB(255, 211, 210, 211),
      ),

      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.bungalow, color: Colors.black),
            label: "home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.black),
            label: "profile",
          ),
        ],
      ),
    );
  }
  

}

//untuk layout tablet
class Tablet extends StatelessWidget {
  const Tablet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),

      appBar: AppBar(
        title: Text("Potions"),
        actions: [Icon(Icons.shopping_cart)],
        actionsPadding: EdgeInsets.fromLTRB(0, 0, 25, 0),
        backgroundColor: Color.fromARGB(255, 211, 210, 211),
      ),

      body: PotionCards(),

      drawer: SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.10,
        child: Drawer(
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [Icon(Icons.bungalow, size: 50), Text("Home")],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [Icon(Icons.grass, size: 50), Text("Ingredients")],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PotionCards extends StatelessWidget {
  const PotionCards({super.key});

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.sizeOf(context).width;
    // var screenHeight = MediaQuery.sizeOf(context).height;

    var data = [
      (
        potion: "strength",
        desc: "drink and get stronger",
        brewer: "muscle wiz",
        img: "assets/images/potions_str.png",
      ),

      (
        potion: "invisible",
        desc: "turn you invisible",
        brewer: "mystery wizard",
        img: "assets/images/potions_invis.png",
      ),

      (
        potion: "potion3",
        desc: "potion3 desc",
        brewer: "potion3 brewer",
        img: "",
      ),

      (
        potion: "potion4",
        desc: "potion4 desc",
        brewer: "potion4 brewer",
        img: "",
      ),

      (
        potion: "potion5",
        desc: "potion5 desc",
        brewer: "potion5 brewer",
        img: "",
      ),

      (
        potion: "potion6",
        desc: "potion6 desc",
        brewer: "potion6 brewer",
        img: "",
      ),
    ];

    //individual cards
    var cards = <Widget>[];

    //phone
    if (screenWidth < 600) {
      for (var cardData in data) {
        cards.add(
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetail(cardData)));
            },
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(width: 2, color: Colors.black),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              margin: EdgeInsetsGeometry.fromLTRB(60, 80, 60, 20),
              child: Padding(
                padding: EdgeInsetsGeometry.all(15),
                child: Column(
                  children: [
                    SizedBox(
                      width: (screenWidth / 100) * 50,
                      child: Image.asset(
                        (cardData.img.isNotEmpty
                            ? cardData.img
                            : "assets/images/no_img.png"),
                      ),
                    ),
                    Divider(),
                    Text(
                      cardData.potion,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      cardData.brewer,
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: Colors.black,
                      ),
                    ),
                    Text(cardData.desc, style: TextStyle(color: Colors.black)),
                    OutlinedButton(onPressed: () {}, child: Text("BUY!")),
                  ],
                ),
              ),
            ),
          ),
        );
      }

      return ListView(children: cards);
    }
    // tablet
    else {
      for (var cardData in data) {
        cards.add(
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetail(cardData)));
            },
            child: Container(
              color: Colors.white,
              margin: EdgeInsetsGeometry.all(25),
              child: Padding(
                padding: EdgeInsetsGeometry.all(15),
                child: Row(
                  children: [
                    SizedBox(
                      width: (screenWidth / 100) * 10,
                      child: Image.asset(
                        (cardData.img.isNotEmpty
                            ? cardData.img
                            : "assets/images/no_img.png"),
                      ),
                    ),
                    VerticalDivider(),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            cardData.potion,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            cardData.brewer,
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          Text(cardData.desc),
                          Spacer(),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: () {},
                              child: Text("BUY!"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }

      return GridView.count(
        crossAxisCount: 2,
        childAspectRatio: ((screenWidth / 100) * 40) / 200,
        children: cards,
      );
    }
  }
}
