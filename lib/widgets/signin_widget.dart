import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;

class SigninWidget extends StatefulWidget {
  const SigninWidget({super.key});

  @override
  State<SigninWidget> createState() => _SigninWidgetState();
}

class _SigninWidgetState extends State<SigninWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 305,
      decoration: BoxDecoration(
        color: Color(0xffEF9F27),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          "Sign in",
          style: GoogleFonts.dmSans(fontSize: 14, color: Colors.white),
        ),
      ),
    );
  }
}
