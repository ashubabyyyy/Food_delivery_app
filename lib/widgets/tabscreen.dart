import 'package:flutter/material.dart';

class Tabscreen extends StatelessWidget {
  const Tabscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Tab Screen"),
          bottom: TabBar(
            tabs: [
              Tab(text: "Nearby"),
              Tab(text: "Sales"),
              Tab(text: "Rate"),
              Tab(text: "Fast"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text("First Screen")),
            Center(child: Text("Second Screen")),
            Center(child: Text("Third Screen")),
            Center(child: Text("Fourth Screen")),
          ],
        ),
      ),
    );
  }
}
