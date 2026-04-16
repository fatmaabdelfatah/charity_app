import 'package:charity_app/screens/CampaignDetailsScreen.dart';
import 'package:charity_app/screens/HomeScreen.dart';
import 'package:charity_app/screens/LoginScreen.dart';
import 'package:charity_app/screens/MyDonationScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
      home: MyDonationScreen(),
    );
  }
}




