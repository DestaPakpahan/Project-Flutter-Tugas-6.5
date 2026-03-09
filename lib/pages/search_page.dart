import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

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

  List results = [];

  void searchFood(String keyword){

    final filtered = foods.where((food) {

      final name = food["name"]!.toLowerCase();
      final input = keyword.toLowerCase();

      return name.contains(input);

    }).toList();

    setState(() {
      results = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(20),

      child: Column(

        children: [

          const SizedBox(height: 20),

          TextField(

            decoration: const InputDecoration(
              labelText: "Cari makanan",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),

            onChanged: searchFood,
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(

              itemCount: results.length,

              itemBuilder: (context, index) {

                final food = results[index];

                return Card(
                  child: ListTile(

                    leading: Image.asset(
                      food["image"],
                      width: 40,
                    ),

                    title: Text(food["name"]),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
