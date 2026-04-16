import 'package:charity_app/screens/CampaignDetailsScreen.dart';
import 'package:charity_app/screens/HomeScreen.dart';
import 'package:charity_app/screens/LoginScreen.dart';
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

class MyDonationScreen extends StatelessWidget {
  const MyDonationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("My Donations",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              width: 350,
              height: 250,
              padding: EdgeInsets.all(25),
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(0xffF2FDF6),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0,5),
                )],
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                      child: Text("Total Impact",style: TextStyle(color: Color(0xff0B411D),fontSize: 14,),)),
                  SizedBox(height: 7,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("\$185.00",style: TextStyle(fontSize: 36,color: Color(0xff26D962),fontWeight: FontWeight.bold),),
                      SizedBox(width: 12,),
                      Container(
                        width: 70,
                        height: 16,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xffddf9e7),
                        ),
                        child: Center(child: Text("4 Donations",style: TextStyle(fontSize: 10,color: Color(0xff26D962),),))
                      )
                    ],
                  ),
                  SizedBox(height: 25,),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("Thank you for your generosity! Your contributions have helped multiple communities stay warm and fed this year.",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                      color: Color(0xff0B411D),
                      fontSize: 16,
                        height: 1.5,

                    ),),
                  )
                ],
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(20, 30, 20, 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Donation History",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),),
                Text("View All ",style: TextStyle(color: Color(0xff26D962),fontSize: 12,fontWeight: FontWeight.bold),),

              ],
            ),
          ),
          CardD(campaignName: "Winter Campaign", date: "Mar 2, 2026", donation: "\$50.00"),
          CardD(campaignName: "Ramadan Campaign", date: "Apr 10, 2026", donation: "\$35.00"),
          CardD(campaignName: "Eid Adha", date: "Jul 20, 2025", donation: "\$75.00"),
          Container(
            width: 350,
            height: 90,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Color(0xffddf9e7),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(
                  color: Color(0xff9C948B),
                  blurRadius: 10,
                  offset: Offset(0,5),
                )]
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Color(0xff26D962),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.money_off,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                SizedBox(width: 8,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Ready to help more?",style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.bold),),
                      SizedBox(height: 5,),
                      Text("Every dollar makes a difference in someone's life.",style: TextStyle(color: Color(0xff9C948B),fontSize: 12,),),

                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    minimumSize: Size(0, 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Browse",
                    style: TextStyle(fontSize: 12, color: Color(0xff26D962)),
                  ),
                ),
              ],
            ),
          ),



        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        padding: EdgeInsets.fromLTRB(42, 12, 42, 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home,size: 24,color: Color(0xff9C948B),),
                SizedBox(height: 5,),
                Text("Home",style: TextStyle(color:Color(0xff9C948B),fontSize: 10, ),)
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.favorite_border,size: 24,color: Color(0xff26D962),),
                SizedBox(height: 5,),
                Text("My Impact",style: TextStyle(color:Color(0xff26D962),fontSize: 10, ),)
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person,size: 24,color: Color(0xff9C948B),),
                SizedBox(height: 5,),
                Text("Profile",style: TextStyle(color:Color(0xff9C948B),fontSize: 10, ),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CardD extends StatelessWidget {
  String campaignName;
  String date;
  String donation;
   CardD({required this.campaignName,required this.date,required this.donation});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(
            color: Color(0xff9C948B),
            blurRadius: 10,
            offset: Offset(0,5),
          )]
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xffF2FDF6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_border,
              color: Color(0xff26D962),
              size: 30,
            ),
          ),
          SizedBox(width: 8,),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(campaignName,style: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.bold),),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_rounded,size: 12,color: Color(0xff9C948B)),
                        SizedBox(width: 5,),
                        Text(date,style: TextStyle(color: Color(0xff9C948B),fontSize: 12,fontWeight: FontWeight.bold),),
                      ],
                    ),

                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(donation,style: TextStyle(color: Color(0xff26D962),fontSize: 16,fontWeight: FontWeight.bold),),
                    SizedBox(height: 5,),
                    Text("USD",style: TextStyle(color: Color(0xff9C948B),fontSize: 10,fontWeight: FontWeight.bold),),

                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


