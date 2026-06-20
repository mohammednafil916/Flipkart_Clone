import 'package:flutter/material.dart';

class Product {
  final String name;
  final String description;
  final double price;
  final double rating;
  final String image;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.image,
  });
}

final List<Product> products = [
  Product(
    name: "iPhone 15",
    description: "Apple smartphone with A16 chip",
    price: 75000,
    rating: 4.8,
    image: "assets/images/iPhone 15.jpg",
  ),
  Product(
    name: "Asus ROG Strix G15",
    description: "Gaming laptop with RTX 3060",
    price: 85000,
    rating: 4.5,
    image: "assets/images/ASUS ROG Strix G15.jpg",
  ),
  Product(
    name: "Gaming Mouse",
    description: "RGB gaming mouse",
    price: 1500,
    rating: 4.2,
    image: "assets/images/Gaming Mouse.jpg",
  ),
  Product(
    name: "Samsung TV",
    description: "55-inch 4K Smart TV",
    price: 50000,
    rating: 4.5,
    image: "assets/images/Samsung Tv.jpg",
  ),
  Product(
    name: "Sony Headphones",
    description: "Noise cancelling headphones",
    price: 1990,
    rating: 4.4,
    image: "assets/images/Sony Headphone.jpg",
  ),
  Product(
    name: "Casio Watch",
    description: "Smart wearable device",
    price: 35000,
    rating: 4.7,
    image: "assets/images/Casio Watch.jpg",
  ),
  Product(
    name: "Samsung Galaxy S24",
    description: "Flagship Android smartphone",
    price: 70000,
    rating: 4.6,
    image: "assets/images/Samsung Galaxy S24.jpg",
  ),
  Product(
    name: "Canon Camera",
    description: "Professional DSLR camera",
    price: 65000,
    rating: 4.6,
    image: "assets/images/Canon Camera.jpg",
  ),
  Product(
    name: "MacBook Air",
    description: "Lightweight Apple laptop",
    price: 120000,
    rating: 4.9,
    image: "assets/images/MacBook Air.jpg",
  ),
  Product(
    name: "LG Washing Machine",
    description: "High-efficiency washing machine",
    price: 25000,
    rating: 4.4,
    image: "assets/images/washing machine.jpg",
  ),
];

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff2874F0),
        elevation: 0,
        title: Container(
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const TextField(
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "Search products",
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),

      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            color: Colors.white,
            child: Row(
              children: [
                Text(
                  "${products.length} Products",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.filter_list),
                  label: const Text("Filter"),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.sort),
                  label: const Text("Sort"),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                product.image,
                                height: 110,
                                width: 110,
                                fit: BoxFit.cover,
                              ),
                            ),

                            Positioned(
                              top: 5,
                              left: 5,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  "20% OFF",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                product.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.grey.shade700),
                              ),

                              const SizedBox(height: 8),

                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          product.rating.toString(),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(width: 2),
                                        const Icon(
                                          Icons.star,
                                          size: 12,
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  Text(
                                    "12,000 Ratings",
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              Row(
                                children: [
                                  Text(
                                    "₹${product.price.toInt()}",
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  Text(
                                    "₹${(product.price * 1.2).toInt()}",
                                    style: const TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 5),

                              const Text(
                                "Free Delivery Tomorrow",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              const SizedBox(height: 10),

                              SizedBox(
                                width: double.infinity,
                                height: 38,
                                child: ElevatedButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.shopping_cart,
                                    size: 18,
                                  ),
                                  label: const Text("Add to Cart"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xffFB641B),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
