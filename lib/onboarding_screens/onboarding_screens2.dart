import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/onboarding_screens/onboarding_screens3.dart';
import 'package:fooddeliveryapp/widgets/container_widget.dart'
    show ContainerWidget;
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;

class OnboardingScreens2 extends StatelessWidget {
  const OnboardingScreens2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 150),
          Center(child: Image.asset("assets/images/onboarding2.png")),
          SizedBox(height: 40),
          Text(
            "Free shipping on all orders",
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Color(0xff172B4D),
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Free shipping on the primary order whilst the  ",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff172B4D)),
          ),
          Text(
            "usage of CaPay fee method. ",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff172B4D)),
          ),
          SizedBox(height: 200),

          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => OnboardingScreens3()),
              );
            },
            child: ContainerWidget(),
          ),
        ],
      ),
    );
  }
}
