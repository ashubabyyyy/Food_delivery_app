import 'package:flutter/material.dart';
import 'burger_details_page.dart';

// Make sure every burger has name, price, type, and image
List burger = [
  {
    'name': "Burger King",
    'price': "2.5 ",
    'type': "Food",
    'image': "assets/images/burgerkingim1.png"
  },
  {
    'name': "McDonald's",
    'price': "3.0 ",
    'type': "Food",
    'image': "assets/images/burgerkingim2.png"
  },
  {
    'name': "KFC Burger",
    'price': "2.8 ",
    'type': "Food",
    'image': "assets/images/burgerkingim3.png"
  },
  {
    'name': "Cheese Burger",
    'price': "3.5 ",
    'type': "Food",
    'image': "assets/images/burgerkingim4.png"
  },
];

class Burgers extends StatelessWidget {
  const Burgers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Search bar (UI only for now)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: "Search",
                  suffixIcon: const Icon(Icons.cancel),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(44),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(44),
                    borderSide: const BorderSide(color: Colors.orange),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Burger list
            Expanded(
              child: ListView.builder(
                itemCount: burger.length,
                itemBuilder: (context, index) {
                  final item = burger[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: InkWell(
                      onTap: () {
                        // Navigate to detail page with all details
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BurgerDetailPage(
                              image: item['image'],
                              name: item['name'],
                              price:double.tryParse(item['price'].toString()) ?? 0.0,
                              type: item['type'],
                              
                            ),
                          ),
                        );
                      },
                      child: Container(
                        height: 100,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                item['image'],
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Text(
                                      item['price'],
                                      style: const TextStyle(
                                        color: Colors.orange,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      ". ${item['type']}",
                                      style: const TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 22,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
