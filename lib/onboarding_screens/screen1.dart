import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/onboarding_screens/onboarding_screens2.dart';
import 'package:fooddeliveryapp/widgets/container_widget.dart';
import 'package:google_fonts/google_fonts.dart';

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 150),
          Center(child: Image.asset("assets/images/onboarding1.png")),
          SizedBox(height: 40),
          Text(
            "Diverse & sparkling food.",
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Color(0xff172B4D),
            ),
          ),
          SizedBox(height: 5),
          Text(
            "We use the best local ingredients to create fresh ",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff172B4D)),
          ),
          Text(
            "and delicious food and drinks. ",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff172B4D)),
          ),
          SizedBox(height: 200),

          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => OnboardingScreens2()),
              );
            },
            child: ContainerWidget(),
          ),
        ],
      ),
    );
  }
}
