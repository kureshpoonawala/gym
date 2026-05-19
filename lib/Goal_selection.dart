import 'package:flutter/material.dart';

class goal_selection extends StatefulWidget {
  const goal_selection({super.key});

  @override
  State<goal_selection> createState() => _goal_selectionState();
}

class _goal_selectionState extends State<goal_selection> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const Center(
                    child: Text(
                      "Choose Your Goal",
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Select your primary fitness goal to personalize your plan",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.black54),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 5,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 20,),
                        Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                                color: Colors.greenAccent,
                                borderRadius: BorderRadius.all(Radius.circular(50))),
                            child: Icon(Icons.favorite_border,size: 50,color: Color(0xFF2E7D32))),
                        SizedBox(height: 20,),
                        Text(
                          "General Fitness",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Text("Improve overall health,stamina,and well-being",
                          textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 5,
                            spreadRadius: 10,
                          )]
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          Container(
                              height: 80,
                              width: 80,
                              decoration: BoxDecoration(
                                  color: Colors.greenAccent,
                                  borderRadius: BorderRadius.all(Radius.circular(50))),
                              child: Icon(Icons.local_fire_department_outlined,size: 50,color: Color(0xFF2E7D32))
                          ),
                          SizedBox(height: 20,),
                          Text("Fat Loss",style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),),
                          Text("Burn calories and achieve a leaner physique",textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.black,fontSize: 20),),
                        ],
                      )),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 5,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 20,),
                        Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                                color: Colors.greenAccent,
                                borderRadius: BorderRadius.all(Radius.circular(50))),
                            child: Icon(Icons.fitness_center_outlined,size: 50,color: Color(0xFF2E7D32))),
                        SizedBox(height: 20,),
                        Text(
                          "Muscle Gain",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Text("Improve overall health,stamina,and well-being",
                          textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: 20),
                        ),
                        SizedBox(height: 30,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
