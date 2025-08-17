import 'package:flutter/material.dart';
import '../widgets/top_nav.dart';

class MentionsScreen extends StatelessWidget {
  const MentionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopNav(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Text('Mentions légales', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
          SizedBox(height: 12),
          Text('Editeur: Alassane Samaké — Bamako (Yirimadio). Email: alassane.samake.dev@gmail.com'),
        ]),
      ),
    );
  }
}