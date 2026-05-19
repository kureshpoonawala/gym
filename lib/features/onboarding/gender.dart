import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_app/core/onboarding_provider.dart';
import 'package:gym_app/routes/app_route.dart';

class about_yourself extends ConsumerStatefulWidget {
  const about_yourself({super.key});

  @override
  ConsumerState<about_yourself> createState() => _about_yourselfState();
}

class _about_yourselfState extends ConsumerState<about_yourself> {
  String? gender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            const Center(
              child: Text(
                "Tell Us About Yourself",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 33,
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            const Text(
              "To give you a better experience and results"
              " we need to know your gender",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            RadioListTile(
              title: const Text(
                "MALE",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              value: "MALE",
              groupValue: gender,
              activeColor: Colors.green,
              onChanged: (value) {
                setState(() {
                  gender = value.toString();
                });
              },
            ),
            RadioListTile(
              title: const Text(
                "FEMALE",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              value: "FEMALE",
              groupValue: gender,
              activeColor: Colors.green,
              onChanged: (value) {
                setState(() {
                  gender = value.toString();
                });
              },
            ),
            RadioListTile(
              value: "OTHER",
              title: const Text(
                "OTHER",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              groupValue: gender,
              activeColor: Colors.green,
              onChanged: (value) {
                setState(() {
                  gender = value.toString();
                });
              },
            ),
            const SizedBox(
              height: 50,
            ),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                  onPressed: () {
                    if (gender == null) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        backgroundColor: Colors.green,
                        content: Text(
                          'Please select a gender',
                          style: TextStyle(color: Colors.white, fontSize: 30),
                        ),
                      ));
                    } else {
                      ref.read(onboardingProvider.notifier).setGender(gender!);
                      Navigator.pushNamed(context, approuter.Height);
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
                  )),
            ),
          ],
        ),
      )),
    );
  }
}
