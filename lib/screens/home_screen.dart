import 'package:flutter/material.dart';
import '../widgets/top_nav.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopNav(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Alassane Samaké', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                          SizedBox(height: 8),
                          Text('Développeur logiciel & web — projets : gestion d\'école, réseau social, e‑commerce auto, logiciel magasin', style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 3,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset('assets/images/placeholder.jpeg', fit: BoxFit.cover, height: 160),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text('Compétences', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: const [
              Chip(label: Text('Python')),
              Chip(label: Text('Django')),
              Chip(label: Text('Flutter')),
              Chip(label: Text('HTML/CSS/JS')),
              Chip(label: Text('WebSocket')),
              Chip(label: Text('SQL')),
            ]),

            const SizedBox(height: 26),

            ElevatedButton.icon(
              onPressed: () => context.push('/video'),
              icon: const Icon(Icons.code),
              label: const Text('Voir mes projets'),
            ),

            ElevatedButton.icon(
              onPressed: () => context.push('/video'),
              icon: const Icon(Icons.code),
              label: const Text('Voir ma vidéo de présentation'),
            ),
            
          ],
        ),
      ),
    );
  }
}