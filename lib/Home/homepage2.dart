import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/bestpartners/bestpartners1.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage2 extends StatelessWidget {
  const Homepage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.location_on,
                          color: Colors.grey,
                        ),
                        hintText: "Search on Coody",
                        hintStyle: GoogleFonts.dmSans(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(
                            color: Colors.grey.withOpacity(0.5),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: const BorderSide(
                            color: Color(0xffEF9F27),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.arrow_outward_rounded),
                        const SizedBox(width: 8),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Delivery to",
                              style: GoogleFonts.dmSans(
                                color: const Color(0xffEF9F27),
                                fontSize: 12,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  "1014 Prospect Vall",
                                  style: GoogleFonts.dmSans(fontSize: 14),
                                ),
                                const Icon(
                                  Icons.arrow_drop_down_outlined,
                                  color: Color(0xffEF9F27),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const Spacer(),

                        Container(
                          height: 40,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xffF4F5F7),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.tune,
                                size: 18,
                                color: Color(0xffC1C7D0),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Filter",
                                style: GoogleFonts.dmSans(
                                  fontSize: 12,
                                  color: const Color(0xff172B4D),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    height: 5,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Container(
                height: 323,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => Bestpartners1(),
                                ),
                              );
                            },
                            child: Text(
                              "Best Partners",
                              style: GoogleFonts.dmSans(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "See all",
                            style: GoogleFonts.dmSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: category2.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 116,
                                    width: 205,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.amber,
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: Image.asset(
                                        category2[index]["image2"],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              category2[index]["name2"],
                                              style: GoogleFonts.dmSans(
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(width: 20),
                                            const Icon(
                                              Icons.verified,
                                              color: Colors.green,
                                              size: 16,
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "Open",
                                              style: GoogleFonts.dmSans(
                                                fontSize: 12,
                                                color: Colors.green,
                                              ),
                                            ),
                                            SizedBox(width: 12),
                                            Container(
                                              height: 4,
                                              width: 4,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            SizedBox(width: 12),
                                            Text(
                                              "Santa Nella,CA 95322",
                                              style: GoogleFonts.dmSans(
                                                fontSize: 12,
                                                color: Color(0xff7A869A),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 15),
                                        Row(
                                          children: [
                                            Container(
                                              height: 24,
                                              width: 60,
                                              decoration: BoxDecoration(
                                                color: Color(0xffEF9F27),
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                              ),
                                              child: Row(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 2.0,
                                                        ),
                                                    child: Icon(
                                                      Icons.star,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  SizedBox(width: 2),
                                                  Text(
                                                    '4.5',
                                                    style: GoogleFonts.dmSans(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Container(
                                              height: 4,
                                              width: 6,
                                              decoration: BoxDecoration(
                                                color: Colors.grey,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              "1.5 Km",
                                              style: GoogleFonts.dmSans(
                                                fontSize: 12,
                                              ),
                                            ),
                                            SizedBox(width: 7),
                                            Container(
                                              height: 4,
                                              width: 6,
                                              decoration: BoxDecoration(
                                                color: Colors.grey,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              "Free shipping",
                                              style: GoogleFonts.dmSans(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),

            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.7,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Container(
                    width: 164,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 10,),
                        ClipRRect(
                          child: Image.asset(
                            category4[index]["image4"],
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
                          child: Row(
                            children: [
                              Text(
                                category4[index]["name4"],
                                style: GoogleFonts.dmSans(fontSize: 20),
                              ),
                              SizedBox(width: 5),
                              Icon(Icons.verified, color: Colors.green),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            children: [
                              Text(
                                category4[index]['text1'],
                                style: GoogleFonts.dmSans(
                                  fontSize: 12,
                                  color: Color(0xff00875A),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                category4[index]['text2'],
                                style: GoogleFonts.dmSans(
                                  fontSize: 12,
                                  color: Color(0xff7A869A),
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
          ],
        ),
      ),
    );
  }
}

List category = [
  {'image': "assets/images/sandwich.png", 'name': "Sandwich"},
  {'image': "assets/images/pizza.png", 'name': "Pizza"},
  {'image': "assets/images/burgers.png", 'name': "Burgers"},
  {'image': "assets/images/sandwich.png", 'name': "Mo:MO"},
  {'image': "assets/images/pizza.png", 'name': "Pizza"},
];

List category2 = [
  {'image2': "assets/images/subway.png", 'name2': "Subway"},
  {'image2': "assets/images/subway.png", 'name2': "Taco Bell"},
  {'image2': "assets/images/subway.png", 'name2': "McDonald's"},
];

List category3 = [
  {'image3': "assets/images/burgerking.png", 'name3': "Burger King"},
  {'image3': "assets/images/kfc.png", 'name3': "KFC"},
];

List category4 = [
  {
    'image4': "assets/images/starbucks.png",
    'name4': "Starbucks",
    "text1": "Open",
    'text2': "Coffee",
  },
  {
    'image4': "assets/images/subway2.png",
    'name4': "Starbucks",
    "text1": "Open",
    'text2': "Fast Food",
  },
  {
    'image4': "assets/images/burgerking2.png",
    'name4': "Starbucks",
    "text1": "Open",
    'text2': "Fast Food",
  },
  {
    'image4': "assets/images/tacobell.png",
    'name4': "Starbucks",
    "text1": "Open",
    'text2': "Coffee",
  },
  {
    'image4': "assets/images/pizzahut.png",
    'name4': "Starbucks",
    "text1": "Open",
    'text2': "Fast Food",
  },
  {
    'image4': "assets/images/mcdonalds.png",
    'name4': "Starbucks",
    "text1": "Open",
    'text2': "Fast Food",
  },
];
