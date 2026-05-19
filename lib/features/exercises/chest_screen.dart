import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class ChestScreen extends StatelessWidget {
  const ChestScreen({super.key});

  final List<Map<String, String>> exercises = const [
    {
      "name": "Bench Press", 
      "desc": "3 sets of 10-12 reps", 
      "info": "The classic chest builder for overall mass.",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"
    },
    {
      "name": "Incline Press", 
      "desc": "3 sets of 12 reps", 
      "info": "Targets the upper portion of the pectoral muscles.",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "name": "Chest Fly", 
      "desc": "3 sets of 15 reps", 
      "info": "Great for isolation and stretching the chest fibers.",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"
    },
    {
      "name": "Push-ups", 
      "desc": "4 sets to failure", 
      "info": "A fundamental bodyweight move for endurance.",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "name": "Dips", 
      "desc": "3 sets of 10 reps", 
      "info": "Focuses on the lower chest and triceps.",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chest Exercises"),
        backgroundColor: Colors.blue,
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
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.fitness_center, color: Colors.white),
                ),
                title: Text(
                  exercises[index]['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(exercises[index]['desc']!, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(exercises[index]['info']!),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.play_circle_outline, size: 16, color: Colors.blue),
                        SizedBox(width: 4),
                        Text("Watch Tutorial", style: TextStyle(color: Colors.blue, fontSize: 12, fontWeight: FontWeight.bold)),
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
