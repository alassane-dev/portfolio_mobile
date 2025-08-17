import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TopNav extends StatelessWidget implements PreferredSizeWidget {
  const TopNav({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(children: [
        Container(width: 10, height: 10, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF2563EB))),
        const SizedBox(width: 8),
        const Text('Alassane Samaké')
      ]),
      actions: [
        TextButton(onPressed: () => context.go('/'), child: const Text('Accueil', style: TextStyle(color: Colors.white))),
        TextButton(onPressed: () => context.go('/projets'), child: const Text('Projets', style: TextStyle(color: Colors.white))),
        TextButton(onPressed: () => context.go('/mentions'), child: const Text('Mentions', style: TextStyle(color: Colors.white))),
        TextButton(onPressed: () => context.go('/contact'), child: const Text('Contact', style: TextStyle(color: Colors.white))),
        const SizedBox(width: 8)
      ],
      backgroundColor: const Color(0xFF071025),
      elevation: 0,
    );
  }
}