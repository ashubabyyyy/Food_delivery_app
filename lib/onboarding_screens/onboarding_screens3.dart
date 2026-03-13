import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/login/signin/login1.dart';
import 'package:fooddeliveryapp/widgets/container_widget.dart' show ContainerWidget;
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreens3 extends StatelessWidget {
  const OnboardingScreens3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 150),
          Center(child: Image.asset("assets/images/onboarding3.png")),
          SizedBox(height: 40),
          Text(
            "+24K Restaurants",
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Color(0xff172B4D),
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Easily find your favorite food and have it delivered  ",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff172B4D)),
          ),
          Text(
            "in record time. ",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff172B4D)),
          ),
          SizedBox(height: 200),

          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Login1()),
              );
            },
            child: ContainerWidget(),
          ),
        ],
      ),



    );
  }
}