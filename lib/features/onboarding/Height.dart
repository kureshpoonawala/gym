import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_app/core/onboarding_provider.dart';
import 'package:gym_app/routes/app_route.dart';

class height extends ConsumerStatefulWidget {
  const height({super.key});

  @override
  ConsumerState<height> createState() => _heightState();
}

class _heightState extends ConsumerState<height> {
  // Initial height value
  int centimeter = 180;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(35),
        child: Column(
          children: [
            const Center(
              child: Text(
                "What is Your Height?",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 35,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "This helps us to calculate your fitness plan",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),
            Text(
              "$centimeter cm",
              style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32)),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListWheelScrollView.useDelegate(
                physics: const FixedExtentScrollPhysics(),
                itemExtent: 60,
                onSelectedItemChanged: (index) {
                  setState(() {
                    // Start from 120, jump by 10
                    centimeter = 120 + (index * 10);
                  });
                },
                childDelegate: ListWheelChildBuilderDelegate(
                  // 120 to 230 with gap of 10 is 12 items
                  childCount: 12,
                  builder: (context, index) {
                    int heightValue = 120 + (index * 10);
                    return Center(
                      child: Text(
                        "$heightValue cm",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: centimeter == heightValue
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
                onPressed: () {
                  // SAVE HEIGHT TO PROVIDER
                  ref.read(onboardingProvider.notifier).setHeight(centimeter);
                  Navigator.pushNamed(context, approuter.Weight);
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
