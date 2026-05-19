import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class ShouldersScreen extends StatelessWidget {
  const ShouldersScreen({super.key});

  final List<Map<String, String>> exercises = const [
    {"name": "Military Press", "desc": "3 sets of 10 reps", "info": "Develops massive overhead strength and shoulder mass.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Lateral Raises", "desc": "3 sets of 15 reps", "info": "The key to building wide, capped deltoids.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Front Raises", "desc": "3 sets of 12 reps", "info": "Isolates the anterior (front) head of the shoulder.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Reverse Fly", "desc": "3 sets of 15 reps", "info": "Targets the rear delts and upper back for better posture.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Shrugs", "desc": "4 sets of 12 reps", "info": "Builds the upper trapezius muscles.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shoulder Exercises"),
        backgroundColor: Colors.purple,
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
                  backgroundColor: Colors.purple,
                  child: Icon(Icons.sports_gymnastics, color: Colors.white),
                ),
                title: Text(
                  exercises[index]['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(exercises[index]['desc']!, style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(exercises[index]['info']!),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.play_circle_outline, size: 16, color: Colors.purple),
                        SizedBox(width: 4),
                        Text("Watch Tutorial", style: TextStyle(color: Colors.purple, fontSize: 12, fontWeight: FontWeight.bold)),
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
