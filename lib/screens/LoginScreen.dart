import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 150),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(
                    color: Colors.black,
                    blurRadius: 10,
                    offset: Offset(0,5),
                  )]
              ),
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Color(0xff26D962),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.favorite_border,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
          ),
          SizedBox(height: 30,),
          Text("Welcome to Charity Hub",style: TextStyle(color: Colors.black,fontSize: 24,fontWeight: FontWeight.bold),),
          SizedBox(height: 10,),
          Text("Helping communities together.",style: TextStyle(color: Color(0xff9C948B),fontSize: 14,fontWeight: FontWeight.bold),),
          SizedBox(height: 50,),
          SizedBox(
            width: 380,
            child: TextFormField(
              decoration: InputDecoration(
                labelText: "Email address",
                prefixIcon: Icon(Icons.email_outlined,color: Color(0xff9C948B),),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                ),

              ),
            ),
          ),
          SizedBox(height: 10,),
          SizedBox(
            width: 380,
            child: TextFormField(
              decoration: InputDecoration(
                labelText: "Password ",
                prefixIcon: Icon(Icons.lock_outline_rounded,color: Color(0xff9C948B),),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                ),

              ),
            ),
          ),
          SizedBox(height: 50,),
          SizedBox(
            width: 380,
            child: ElevatedButton(
                onPressed: (){},
                style:ElevatedButton.styleFrom (
                  backgroundColor: Color(0xff26D962),
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

                ),
                child: Text("Login",style: TextStyle(color: Colors.white,fontSize: 16),)),
          ),
          SizedBox(height: 30,),
          Text("Create Account",style: TextStyle(color: Color(0xff26D962),fontSize: 14,fontWeight: FontWeight.bold,),),
          SizedBox(height: 15,),
          Text("Forgot password?",style: TextStyle(color: Color(0xff9C948B),fontSize: 12,fontWeight: FontWeight.bold,),),
          SizedBox(height: 30,),
          Text("Powered by Global Giving Network ?",style: TextStyle(color: Color(0xff9C948B),fontSize: 11,fontWeight: FontWeight.bold,),),




        ],
      ),
    );
  }
}
