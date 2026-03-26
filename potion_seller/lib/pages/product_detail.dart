import 'package:flutter/material.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail(this.potionData, {super.key});

  final ({String potion, String desc, String brewer, String img}) potionData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: SizedBox(
                width: 220,
                child: Image.asset(
                  potionData.img.isNotEmpty ? potionData.img : "assets/images/no_img.png",
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              potionData.potion,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              "Brewer: ${potionData.brewer}",
              style: const TextStyle(
                fontSize: 18,
                decoration: TextDecoration.underline,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              potionData.desc,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),
            Spacer(),
            Row(
              children: [
                LikeButton(),
                Expanded(
                  child: OutlinedButton(
                      onPressed: () {},
                      child: const Text("BUY!"),
                    ),
                ),
              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.bungalow, color: Colors.black),
            label: "home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grass, color: Colors.black),
            label: "ingredients",
          ),
        ],
      ),
    );
  }
}


class LikeButton extends StatefulWidget {
  const LikeButton({super.key});
  
  @override
  State<LikeButton> createState() => _LikeButton();
  
}

class _LikeButton extends State<LikeButton> {
  bool isliked = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(
        onPressed: (){
          setState(() {
            isliked = !isliked;
          });
        }, 
        icon: isliked ? Icon(Icons.thumb_up_rounded) : Icon(Icons.thumb_up_outlined)),
    );
  }
}