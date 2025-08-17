import 'package:flutter/material.dart';
import '../widgets/top_nav.dart';
import '../widgets/project_card.dart';

class ProjetsScreen extends StatelessWidget {
  const ProjetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {
        'title': 'Gestion d\'école',
        'desc': 'Gestion des matières, notes, bulletins PDF, classement, statistique, messagerie interne',
        'tech': 'Django, Chart.js, PostgreSQL'
      },
      {
        'title': 'Réseau social',
        'desc': 'Feed personnalisé, chat temps réel, appels audio/vidéo, app mobile Flutter en cours',
        'tech': 'WebSocket, Flutter, Django'
      },
      {
        'title': 'E-commerce automobile',
        'desc': 'Publication d\'annonces, filtres, commentaires, messagerie acheteur-vendeur',
        'tech': 'Django, HTML/CSS/JS'
      },
      {
        'title': 'Logiciel magasin',
        'desc': 'Gestion stocks, factures PDF avec QR, suivi ventes',
        'tech': 'Python, Tkinter, ReportLab'
      }
    ];

    final crossAxisCount = MediaQuery.of(context).size.width > 900
        ? 3
        : MediaQuery.of(context).size.width > 600
            ? 2
            : 1;

    return Scaffold(
      appBar: const TopNav(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Text('Projets',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
              ),
              itemCount: projects.length,
              itemBuilder: (context, i) {
                final p = projects[i];
                return ProjectCard(
                  title: p['title']!,
                  description: p['desc']!,
                  tech: p['tech']!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
