import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Bestpartners1 extends StatelessWidget {
  const Bestpartners1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50),
            Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  SizedBox(height: 15),
                  Container(
                    height: 5,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Best Partners",
                    style: GoogleFonts.dmSans(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 25),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                          vertical: 12,
                        ),
                        child: Align(
                          alignment: AlignmentGeometry.center,
                          child: Container(
                            height: 294,
                            width: 350,
                            decoration: BoxDecoration(color: Colors.white),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(25),
                                    topRight: Radius.circular(25),
                                  ),
                                  child: Image.asset(
                                    bestpartners[index]["image"],
                                    fit: BoxFit.cover,
                                    width: double.maxFinite,
                                  ),
                                ),
                                SizedBox(height: 12),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5.0,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                      bestpartners[index]["text"],
                                        style: GoogleFonts.dmSans(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Icon(Icons.verified, color: Colors.green),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 2),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5.0,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        "Open",
                                        style: GoogleFonts.dmSans(
                                          fontSize: 12,
                                          color: Colors.green,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        "Coffee",
                                        style: GoogleFonts.dmSans(fontSize: 12),
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        "Tea",
                                        style: GoogleFonts.dmSans(fontSize: 12),
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        "Cake",
                                        style: GoogleFonts.dmSans(fontSize: 12),
                                      ),
                                      SizedBox(width: 10),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      height: 24,
                                      width: 50,
                                      decoration: BoxDecoration(
                                        color: Color(0xffEF9F27),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(Icons.star, color: Colors.white),
                                          Text(
                                            '4.5',
                                            style: GoogleFonts.dmSans(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 20),
                                    Icon(Icons.location_on_outlined),
                                    Text(
                                      '1.5 Km',
                                      style: GoogleFonts.dmSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 20),
                                    Icon(Icons.attach_money_outlined),
                                    Text(
                                      "Free Shipping",
                                      style: GoogleFonts.dmSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List bestpartners = [
  {'image': "assets/images/subway3.png", 'text': "Subway"},
  {'image': "assets/images/tacobell2.png", 'text': "Taco Bell"},
  {'image': "assets/images/subway3.png", 'text': "Subway"},
];
