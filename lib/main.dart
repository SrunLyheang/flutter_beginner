import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'components/Product_card.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //   Top bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: Image.network(
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTs4VDfJH0hMnXbm5x81PWp6RiOk4m_YcM4-tQtDhe5uQ&s=10",
          height: 80,
          fit: BoxFit.contain,
        ),
      ),
      //   Body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //   Search bar
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.yellow),
                      const SizedBox(width: 0),
                      const Expanded(child: Text("Sofa")),
                      Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.yellowAccent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        alignment: Alignment.center,
                        child: const Text("Search"),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              //   Banner
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1583847268964-b28dc8f51f92?w=800',
                    ),

                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      right: 5,
                      top: 12,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Make Life\nAt Home Better",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Colors.brown,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "UP TO 70% OFF",
                            style: TextStyle(
                              fontSize: 21,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const Text(
                  "New Arrivals",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                children: const [
                  ProductCard(
                    imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQKEEUKCu12lZ-s8_qzCiIE0x_4S-y1Z77bvlPYc-F8Pg&s=10",
                    title: "Skincare",
                    price: "67\$",
                  ),
                  ProductCard(
                    imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8e4kNv1qUZSjuqb7Vd4-BNjcqDwR2OUyypugMzXcycg&s=10",
                    title: "Earphones Ultra Pro MAX Version CHINA Premium version ",
                    price: "69\$",
                  ),
                  ProductCard(
                    imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7rWwQ5CLvU3IlP8r7t3q_buYBEP1Cz3wa6Cae3n2vBQ&s",
                    title: "Necklace",
                    price: "2507\$",
                  ),
                  ProductCard(
                    imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLiUD6aN6FwlTrEnOCBapwc-149Hf6hzKAYBOPKYO5XQ&s=10",
                    title: "Plain color Mug comes with 5 unique designed colors",
                    price: "1\$",
                    colorText: "5 Colors",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Shop'),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person),
          label: "Me"),
        ],
      ),
    );
  }
}
