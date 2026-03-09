import 'dart:math';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final foods = [

    {"name": "Nasi Goreng", "image": "assets/foods/nasi_goreng.jpg"},
    {"name": "Mie Goreng", "image": "assets/foods/mie_goreng.jpg"},
    {"name": "Bakso", "image": "assets/foods/bakso.jpg"},
    {"name": "Sate", "image": "assets/foods/sate.jpg"},
    {"name": "Soto", "image": "assets/foods/soto.jpg"},
    {"name": "Katsu", "image": "assets/foods/katsu.jpg"},
    {"name": "Mie Ayam", "image": "assets/foods/mie_ayam.jpg"},
    {"name": "Nasi Padang", "image": "assets/foods/nasi_padang.jpg"},
    {"name": "Rawon", "image": "assets/foods/rawon.jpg"}

  ];

  String name = "Klik tombol untuk memilih menu";
  String image = "assets/foods/nasi_goreng.jpg";

  void randomMenu(){

    final random = Random();
    final food = foods[random.nextInt(foods.length)];

    setState(() {
      name = food["name"]!;
      image = food["image"]!;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Text(
            "Menu Hari Ini",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          /// ANIMASI SLIDE MENU
          AnimatedSwitcher(

            duration: const Duration(milliseconds: 400),

            transitionBuilder: (child, animation) {

              final slide = Tween<Offset>(
                begin: const Offset(-1, 0),
                end: Offset.zero,
              ).animate(animation);

              return SlideTransition(
                position: slide,
                child: child,
              );
            },

            child: Card(
              key: ValueKey(name),
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [

                    Image.asset(
                      image,
                      height: 180,
                    ),

                    const SizedBox(height: 15),

                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )

                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          ElevatedButton.icon(

            onPressed: randomMenu,

            icon: const Icon(Icons.shuffle),

            label: const Text("Acak Menu"),

            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 15,
              ),
            ),
          )

        ],
      ),
    );
  }
}
