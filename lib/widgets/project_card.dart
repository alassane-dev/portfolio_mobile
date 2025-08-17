import 'package:flutter/material.dart';

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String tech;
  const ProjectCard({super.key, required this.title, required this.description, required this.tech});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        ClipRRect(borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)), child: Image.asset('assets/images/placeholder.png', width: 220, height: 140, fit: BoxFit.cover)),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(description),
              const SizedBox(height: 8),
              Text('Tech: ' + tech, style: const TextStyle(fontSize: 12, color: Colors.white60)),
              const SizedBox(height: 8),
              Row(children: [
                ElevatedButton(onPressed: () {}, child: const Text('Voir')),
                const SizedBox(width: 8),
                OutlinedButton(onPressed: () {}, child: const Text('GitHub'))
              ])
            ]),
          ),
        )
      ]),
    );
  }
}