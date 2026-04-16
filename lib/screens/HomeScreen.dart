import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0xff26D962),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(Icons.favorite_border,color: Colors.white,),
        ),
        title: Text("Charity Hub",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage("https://th.bing.com/th/id/OIP.dCpgPQ0i-xX2gZ-yonm54gHaHa?w=191&h=191&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3"),

            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 250,
              color: Color(0xffF2FDF6),
              child: Column(
                children: [
                  SizedBox(height: 40,),
                  Padding(
                      padding: EdgeInsets.only(right: 245),
                      child: Text("Welcome!",style: TextStyle(color: Colors.black,fontSize: 24,fontWeight: FontWeight.bold),)),
                  SizedBox(height: 8,),
                  Text("Support causes that matter to you and track your impact.",style: TextStyle(color: Color(0xff9C948B),fontSize: 14,fontWeight: FontWeight.bold),),
                  SizedBox(height: 20,),
                  Container(
                    width: 350,
                    padding: EdgeInsets.all(10),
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Global Impact Today",style: TextStyle(color: Color(0xff9C948B),fontSize: 12,),),
                            SizedBox(height: 5,),
                            Text("\$12,450 Donated",style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.bold),),

                          ],
                        )
                      ],
                    ),
                  ),


                ],
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(20, 30, 20, 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Active Campaigns",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),),
                  Text("See All ",style: TextStyle(color: Color(0xff9C948B),fontSize: 12,fontWeight: FontWeight.bold),),

                ],
              ),
            ),
            Item(imgLink: "assets/images/Winter.jpg", type: "Emergency", eventName: "Winter Warmth Appeal", description: "Providing warm blankets, thermal clothing, and heating for families in displaced camps during freezing temperatures."),
            Item(imgLink: "assets/images/food.jpg", type: "Food", eventName: "Ramadan Food Baskets", description: "Ensure no one goes hungry this holy month. We distribute essential food packs to low-income families globally."),
            Item(imgLink: "assets/images/Eid.jpg", type: "Religious", eventName: "Eid Adha Qurbani", description: "Share the joy of Eid with those in need. Your contribution helps provide fresh meat to underprivileged communities."),
            Item(imgLink: "assets/images/water.jpg", type: "Infrastructure", eventName: "Sustainable Clean Water", description: "Building solar-powered water wells in remote villages to provide long-term access to safe, clean drinking water."),
            Container(
              width: double.infinity,
              height: 50,
              margin: EdgeInsets.fromLTRB(10, 35, 10, 50),
              child: Text("\"We make a living by what we get, but we make a life by what we give.\"",style: TextStyle(color:Color(0xff9C948B),fontSize: 12,fontWeight: FontWeight.bold )),
            ),
          ],
        ),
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
                Icon(Icons.home,size: 24,color: Color(0xff26D962),),
                SizedBox(height: 5,),
                Text("Home",style: TextStyle(color:Color(0xff26D962),fontSize: 10, ),)
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.favorite_border,size: 24,color: Color(0xff9C948B),),
                SizedBox(height: 5,),
                Text("My Impact",style: TextStyle(color:Color(0xff9C948B),fontSize: 10, ),)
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

class Item extends StatelessWidget {
  String imgLink;
  String type;
  String eventName;
  String description;
   Item({required this.imgLink,required this.type,required this.eventName,required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
          boxShadow: [BoxShadow(
            color: Color(0xff9C948B),
            blurRadius: 10,
            offset: Offset(0,5),
          )]
      ),
      child: Column(
        children: [
          Container(
            width: 350,
            height: 200,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
                image: DecorationImage(
                  image:AssetImage(imgLink),
                  fit: BoxFit.cover,

                )
            ),
            clipBehavior: Clip.antiAlias,
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    minimumSize: Size(0, 30),
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(type,style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.bold)),
                ),
              ),
            ),

          ),
          Container(
            width: 350,
            height: 150,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(eventName,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 18),),
                    Icon(Icons.trending_up_outlined,color: Color(0xff26D962),)
                  ],
                ),
                SizedBox(height: 8,),
                Text(description,
                  style: TextStyle(
                    color: Color(0xff9C948B),
                    fontSize: 14,
                  ),),
                SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Active Campaign",style: TextStyle(color: Color(0xff26D962),fontWeight: FontWeight.bold,fontSize: 12),),
                    Container(
                      width: 111,
                      height: 32,
                      child: Row(
                        children: [
                          Text("View Details",style: TextStyle(color: Color(0xff26D962),fontWeight: FontWeight.bold,fontSize: 12),),
                          Icon(Icons.arrow_forward,color:Color(0xff26D962),size: 14,)

                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
