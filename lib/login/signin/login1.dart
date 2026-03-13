import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/widgets/signin_widget.dart';
import 'package:google_fonts/google_fonts.dart';

class Login1 extends StatelessWidget {
  const Login1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 150),
          Center(child: Image.asset("assets/icons/cooklogo.png")),
          SizedBox(height: 40),
          Text(
            "Welcome Back",
            style: GoogleFonts.dmSans(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "Hello Jos, sign in to continue!",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff7A869A)),
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                "Or",
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  color: Color(0xff7A869A),
                ),
              ),
              Text(
                " Create new account",
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  color: Color(0xffEF9F27),
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: TextFormField(
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: TextFormField(
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          SigninWidget(),
          SizedBox(height: 20),
          Text(
            "Forgot Password?",
            style: GoogleFonts.dmSans(fontSize: 12, color: Color(0xffEF9F27)),
          ),
          SizedBox(height: 10),
          Text(
            "OR",
            style: GoogleFonts.dmSans(fontSize: 14, color: Color(0xff7A869A)),
          ),SizedBox(height: 8,),
          Container(
            height: 48,
            width: 305,
            decoration: BoxDecoration(
              color: Color(0xffF4F5F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.facebook, color: Color(0xff1877F2)),
                SizedBox(width: 50),
                Text(
                  "Connect with Facebook",
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    color: Color(0xff172B4D),
                  ),
                ),
              ],
            ),
          ),SizedBox(height: 12,),
          Container(
            height: 48,
            width: 305,
            decoration: BoxDecoration(
              color: Color(0xffF4F5F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.facebook,color: Color(0xff1877F2)),
                SizedBox(width: 50),
                Text(
                  "Connect with Google",
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    color: Color(0xff172B4D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
