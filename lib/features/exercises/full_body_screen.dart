import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class FullBodyScreen extends StatelessWidget {
  const FullBodyScreen({super.key});

  final List<Map<String, String>> exercises = const [
    {"name": "Burpees", "desc": "3 sets of 15 reps", "info": "High-intensity movement that burns fat and builds stamina.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Clean and Press", "desc": "3 sets of 10 reps", "info": "Explosive movement that targets almost every muscle group.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Mountain Climbers", "desc": "3 sets of 45 seconds", "info": "Excellent for core stability and cardiovascular health.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Kettlebell Swings", "desc": "3 sets of 20 reps", "info": "Develops explosive power in the hips and glutes.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Plank to Push-up", "desc": "3 sets of 12 reps", "info": "Great for core strength and upper body stability.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Full Body Exercises"),
        backgroundColor: Colors.amber,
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
                  backgroundColor: Colors.amber,
                  child: Icon(Icons.flash_on, color: Colors.white),
                ),
                title: Text(
                  exercises[index]['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(exercises[index]['desc']!, style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(exercises[index]['info']!),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.play_circle_outline, size: 16, color: Colors.amber),
                        SizedBox(width: 4),
                        Text("Watch Tutorial", style: TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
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
