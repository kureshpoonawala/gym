import 'package:flutter/material.dart';

class post extends StatefulWidget {
  const post({super.key});

  @override
  State<post> createState() => _postState();
}

class _postState extends State<post> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("API-HOMEPAGE",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: 1,
        itemBuilder: (context,index)  {
          return Container(
            height: 120,
            width: 400,
            color: Colors.green,
            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
            margin: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("userId: USER",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                Text("id: USER",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                Text("title: USER",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                Text("body: USER",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
              ],
            ),
          );
        }
      ),
    );
  }
}
