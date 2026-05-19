import 'package:flutter/material.dart';
import 'package:gym_app/routes/app_route.dart';

import 'auth_service.dart';

class email_verify extends StatefulWidget {
  const email_verify({super.key});

  @override
  State<email_verify> createState() => _email_verifyState();
}

class _email_verifyState extends State<email_verify> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Verify Your Email",
        style: TextStyle(
          fontWeight: FontWeight.bold,fontSize: 30,color: Colors.black
        )),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Verification Email sent.\nPlease check your Email.",textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20,
            ),),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: () async{
              bool isVerified = await AuthService().isEmailVerified();
              if (isVerified) {
                Navigator.pushNamed(context, approuter.age);
              }else{
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Email not verified"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
              child: Text("Verified",style: TextStyle(
              fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white,
            ),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,),
            ),
            SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}
