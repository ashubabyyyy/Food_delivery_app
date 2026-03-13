import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;

class ContainerWidget extends StatefulWidget {
  const ContainerWidget({super.key});

  @override
  State<ContainerWidget> createState() => _ContainerWidgetState();
}

class _ContainerWidgetState extends State<ContainerWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 305,
      decoration: BoxDecoration(
        color: Color(0xffEF9F27),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: Text(
          "Get Started",
          style: GoogleFonts.dmSans(fontSize: 14, color: Colors.white),
        ),
      ),
    );
  }
}
