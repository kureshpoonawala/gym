import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingData {
  final String? gender;
  final int? age;
  final int? height;
  final int? weight;

  OnboardingData({this.gender, this.age, this.height, this.weight});

  OnboardingData copyWith({
    String? gender,
    int? age,
    int? height,
    int? weight,
  }) {
    return OnboardingData(
      gender: gender ?? this.gender,
      age: age ?? this.age,
      height: height ?? this.height,
      weight: weight ?? this.weight,
    );
  }
}

class OnboardingNotifier extends StateNotifier<OnboardingData> {
  OnboardingNotifier() : super(OnboardingData());

  void setGender(String gender) => state = state.copyWith(gender: gender);
  void setAge(int age) => state = state.copyWith(age: age);
  void setHeight(int height) => state = state.copyWith(height: height);
  void setWeight(int weight) => state = state.copyWith(weight: weight);
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingData>((ref) {
  return OnboardingNotifier();
});
