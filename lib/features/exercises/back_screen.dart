import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class BackScreen extends StatelessWidget {
  const BackScreen({super.key});

  final List<Map<String, String>> exercises = const [
    {"name": "Deadlifts", "desc": "3 sets of 8 reps", "info": "The ultimate full-body and posterior chain builder.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Pull-ups", "desc": "3 sets to failure", "info": "Excellent for back width and upper body strength.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "Lat Pulldowns", "desc": "3 sets of 12 reps", "info": "Targets the Latissimus Dorsi for a V-taper look.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"name": "Bent Over Rows", "desc": "3 sets of 10 reps", "info": "Builds thickness in the middle and upper back.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
    {"name": "T-Bar Rows", "desc": "3 sets of 12 reps", "info": "Great isolation for the rhomboids and traps.", "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Back Exercises"),
        backgroundColor: Colors.orange,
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
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.accessibility_new, color: Colors.white),
                ),
                title: Text(
                  exercises[index]['name']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(exercises[index]['desc']!, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(exercises[index]['info']!),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.play_circle_outline, size: 16, color: Colors.orange),
                        SizedBox(width: 4),
                        Text("Watch Tutorial", style: TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold)),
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
