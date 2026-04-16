import 'package:flutter/material.dart';
class CampaignDetailsScreen extends StatelessWidget {
  const CampaignDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back_ios_new_outlined,size: 24,color: Colors.black,),
        title: Text("Winter Campaign",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              width: 350,
              height: 250,
              margin: EdgeInsets.fromLTRB(15, 15, 15, 25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0,5),
                )],
                image:DecorationImage(
                  image: AssetImage("assets/images/blanket.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              clipBehavior: Clip.antiAlias,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 45),
            child: Text("Winter Blanket & Clothing Drive",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12,horizontal: 39),
            child: Text("Helping communities in the Northern Region survive the harshest winter months with essential supplies and emergency kits.",
              style: TextStyle(
                color: Color(0xff9C948B),
                fontSize: 14,
              ),),
          ),
          Row(
            children: [
              Container(
                width: 111,
                height: 25,
                margin: EdgeInsets.only(left: 35),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Color(0xffF2FDF6),
                ),
                child: Row(
                  children: [
                    Icon(Icons.radar,size: 14,color: Color(0xff0B411D),),
                    Text("\$25,000 Goal",style: TextStyle(color: Color(0xff0B411D),fontSize: 12,fontWeight: FontWeight.bold),),
                  ],

                ),
              ),
              Container(
                width: 111,
                height: 25,
                margin: EdgeInsets.only(left: 35),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Color(0xffF0F7FE),
                ),
                child: Row(
                  children: [
                    Icon(Icons.trending_up_outlined,size: 14,color: Color(0xff042649),),
                    Text("55% Funded",style: TextStyle(color: Color(0xff042649),fontSize: 12,fontWeight: FontWeight.bold),),
                  ],

                ),
              ),
            ],
          ),
          SizedBox(height: 5,),
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              width: 111,
              height: 25,
              margin: EdgeInsets.only(left: 35),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Color(0xffF6F5F4),
              ),
              child: Row(
                children: [
                  Icon(Icons.location_on_outlined,size: 14,color: Color(0xff9C948B),),
                  Text("Northern Region",style: TextStyle(color: Color(0xff9C948B),fontSize: 12,fontWeight: FontWeight.bold),),
                ],

              ),
            ),
          ),
          SizedBox(height: 12,),
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              width: 170,
              height: 40,
              margin: EdgeInsets.only(left: 35),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Icon(Icons.favorite_border,size: 16,color: Color(0xff26D962),),
                  SizedBox(width: 5,),
                  Text("About the Cause",style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.bold),),
                ],

              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 39),
            child: Text("Every year, thousands of families struggle to find adequate warmth during the sub-zero winter temperatures. Our Winter Campaign aims to bridge this gap by distributing high-quality thermal blankets, heavy coats, and boots to those most at risk.",
              style: TextStyle(
                color: Color(0xff9C948B),
                fontSize: 14,
              ),),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 39),
            child: Text("Your contribution goes directly towards the procurement and local distribution of these supplies. We work with verified ground partners to ensure that every dollar reaches the people who need it most.",
              style: TextStyle(
                color: Color(0xff9C948B),
                fontSize: 14,
              ),),
          ),

        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 380,
              child: ElevatedButton(
                  onPressed: (){},
                  style:ElevatedButton.styleFrom (
                    backgroundColor: Color(0xff26D962),
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

                  ),
                  child: Text("Donate Now",style: TextStyle(color: Colors.white,fontSize: 16),)),
            ),
            SizedBox(height: 5,),
            Text("Join 1,240 others supporting this cause",style: TextStyle(color: Color(0xff9C948B),fontSize: 10,fontWeight: FontWeight.bold,),),


          ],
        ),
      ),
    );
  }
}
