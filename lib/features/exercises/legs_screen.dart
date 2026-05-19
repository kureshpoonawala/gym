import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class LegsScreen extends StatelessWidget {
  const LegsScreen({super.key});

  final List<Map<String, String>> exercises = const [
    {"name": "Squats", "desc": "4 sets of 10 reps", "info": "The king of leg exercises for overall lower body power.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Leg Press", "desc": "3 sets of 15 reps", "info": "Allows for heavy loading with less back strain.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Lunges", "desc": "3 sets of 12 per leg", "info": "Targets quads, hamstrings, and glutes effectively.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Leg Curls", "desc": "3 sets of 15 reps", "info": "Essential for isolating the hamstrings.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Calf Raises", "desc": "4 sets of 20 reps", "info": "Focuses on building strength and size in the calves.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Leg Exercises"),
        backgroundColor: Colors.green,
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
                  backgroundColor: Colors.green,
                  child: Icon(Icons.directions_run, color: Colors.white),
                ),
                title: Text(
                  exercises[index]['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(exercises[index]['desc']!, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(exercises[index]['info']!),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.play_circle_outline, size: 16, color: Colors.green),
                        SizedBox(width: 4),
                        Text("Watch Tutorial", style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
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
