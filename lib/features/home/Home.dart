import 'package:flutter/material.dart';
import 'package:gym_app/core/firestore_service.dart';
import 'package:gym_app/features/home/drawer.dart';

import '../../routes/app_route.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  Map<String, dynamic>? userData;
  bool isloading = true;

  // 6-Day Workout Plan Data
  final List<Map<String, dynamic>> weeklyWorkouts = [
    {
      "day": "Day 1",
      "target": "Chest",
      "icon": Icons.fitness_center,
      "color": Color(0xFFE3F2FD), // Light Blue
      "exercises": "Bench Press, Incline Fly, Push-ups",
      "accent": Colors.blue,
      "route": approuter.chest
    },
    {
      "day": "Day 2",
      "target": "Back",
      "icon": Icons.accessibility_new,
      "color": Color(0xFFFFF3E0), // Light Orange
      "exercises": "Deadlifts, Pull-ups, Lat Pulldowns",
      "accent": Colors.orange,
      "route": approuter.back
    },
    {
      "day": "Day 3",
      "target": "Legs",
      "icon": Icons.directions_run,
      "color": Color(0xFFE8F5E9), // Light Green
      "exercises": "Squats, Lunges, Leg Extensions",
      "accent": Colors.green,
      "route": approuter.legs
    },
    {
      "day": "Day 4",
      "target": "Shoulders",
      "icon": Icons.sports_gymnastics,
      "color": Color(0xFFF3E5F5), // Light Purple
      "exercises": "Military Press, Lateral Raises, Shrugs",
      "accent": Colors.purple,
      "route": approuter.shoulders
    },
    {
      "day": "Day 5",
      "target": "Arms",
      "icon": Icons.bolt,
      "color": Color(0xFFFFEBEE), // Light Red
      "exercises": "Bicep Curls, Tricep Dips, Hammer Curls",
      "accent": Colors.red,
      "route": approuter.arms
    },
    {
      "day": "Day 6",
      "target": "Full Body",
      "icon": Icons.flash_on,
      "color": Color(0xFFFFFDE7), // Light Yellow
      "exercises": "Burpees, Planks, Kettlebell Swings",
      "accent": Colors.amber,
      "route": approuter.fullBody
    },
  ];

  @override
  void initState() {
    super.initState();
    loaduserdata();
  }

  void loaduserdata() async {
    try {
      final data = await FirestoreService().getuserdata();
      setState(() {
        userData = data;
        isloading = false;
      });
    } catch (e) {
      setState(() {
        isloading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "GYM TRACKER",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        centerTitle: true,
        elevation: 0,
      ),
      body: isloading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Color(0xFF2E7D32),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello, ${userData?["username"] ?? "Athlete"}!",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "Ready to crush your workout today?",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "6-Day Workout Plan",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 15),
                        
                        // Workout Grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: weeklyWorkouts.length,
                          itemBuilder: (context, index) {
                            final workout = weeklyWorkouts[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, workout['route']);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    )
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: workout['color'],
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        workout['icon'], 
                                        size: 32, 
                                        color: workout['accent']
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      workout['day']!,
                                      style: TextStyle(
                                        color: Colors.grey[600], 
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      workout['target']!,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                      child: Text(
                                        workout['exercises']!,
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12, 
                                          color: Colors.grey[500],
                                          fontStyle: FontStyle.italic
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        
                        const SizedBox(height: 25),
                        
                        // Motivational Image or Banner
                        Container(
                          width: double.infinity,
                          height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: const DecorationImage(
                              image: AssetImage("lib/assests/gym.png"),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: LinearGradient(
                                colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                              ),
                            ),
                            alignment: Alignment.bottomLeft,
                            padding: const EdgeInsets.all(15),
                            child: const Text(
                              "Consistency is Key",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      drawer: const drawer_1(),
    );
  }
}
