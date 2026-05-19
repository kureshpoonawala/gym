import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_app/core/firestore_service.dart';
import 'package:gym_app/routes/app_route.dart';
import '../../core/onboarding_provider.dart';

class weight extends ConsumerStatefulWidget {
  const weight({super.key});

  @override
  ConsumerState<weight> createState() => _weightState();
}

class _weightState extends ConsumerState<weight> {
  int selectedweight = 60;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(35),
        child: Column(
          children: [
            const Text(
              "What is Your Weight?",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 35,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            const Text(
              "Weight in KG. Don't worry, you can always change it later",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              "$selectedweight kg",
              style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.green),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListWheelScrollView.useDelegate(
                physics: const FixedExtentScrollPhysics(),
                itemExtent: 60,
                onSelectedItemChanged: (index) {
                  setState(() {
                    // Start from 30, jump by 1
                    selectedweight = 30 + (index * 1);
                  });
                },
                childDelegate: ListWheelChildBuilderDelegate(
                  // 30 to 250 with gap of 1 is 221 items
                  childCount: 221,
                  builder: (context, index) {
                    int weightValue = 30 + (index * 1);
                    return Center(
                      child: Text(
                        "$weightValue kg",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: selectedweight == weightValue
                              ? const Color(0xFF2E7D32)
                              : Colors.black45,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () async {
                  final data = ref.read(onboardingProvider);
                  showDialog(context: context,
                      barrierDismissible: false,
                      builder: (context) => const Center(child: CircularProgressIndicator(),)
                  );
                  try {
                    print("attempting to save Firestore...");
                    await FirestoreService().userdata(
                        gender: data.gender,
                        age: data.age,
                        height: data.height,
                        weight: selectedweight);

                    print("Firestore saved");
                    if (mounted) {
                      Navigator.pop(context);
                      Navigator.pushNamedAndRemoveUntil(context, approuter.Home, (route) => false);
                    }
                  } catch (e) {
                    print("Error saving Firestore: $e");
                     if (mounted) {
                       Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: const Color(0xFF2E7D32),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5),
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
