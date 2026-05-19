import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class ArmsScreen extends StatelessWidget {
  const ArmsScreen({super.key});

  final List<Map<String, String>> exercises = const [
    {"name": "Bicep Curls", "desc": "3 sets of 12 reps", "info": "The most effective movement for building bicep peaks.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Tricep Pushdowns", "desc": "3 sets of 15 reps", "info": "Great for isolating the triceps using a cable machine.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Hammer Curls", "desc": "3 sets of 12 reps", "info": "Targets the brachialis and forearm for arm thickness.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Skull Crushers", "desc": "3 sets of 10 reps", "info": "A powerful movement for building the long head of the tricep.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Preacher Curls", "desc": "3 sets of 12 reps", "info": "Isolates the biceps by preventing momentum.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arm Exercises"),
        backgroundColor: Colors.red,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExerciseDetailScreen(
                    exerciseName: exercises[index]['name']!,
                    description: exercises[index]['info']!,
                    videoUrl: exercises[index]['video']!,
                  ),
                ),
              );
            },
            child: Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: const CircleAvatar(
                  backgroundColor: Colors.red,
                  child: Icon(Icons.bolt, color: Colors.white),
                ),
                title: Text(
                  exercises[index]['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(exercises[index]['desc']!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(exercises[index]['info']!),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.play_circle_outline, size: 16, color: Colors.red),
                        SizedBox(width: 4),
                        Text("Watch Tutorial", style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    )
                  ],
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          );
        },
      ),
    );
  }
}
