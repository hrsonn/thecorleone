import 'package:flutter/material.dart';

import 'features/auth/pages/login_page.dart';
import 'features/home/pages/home_page.dart';
import 'features/trilogy/pages/trilogy_page.dart';
import 'features/trilogy/pages/film_detail_page.dart';
import 'features/characters/pages/characters_page.dart';
import 'features/characters/pages/personagens_admin_page.dart';
import 'features/reports/pages/personagens_report_page.dart';
import 'features/director/pages/director_page.dart';
import 'features/behind_scenes/pages/behind_scenes_page.dart';
import 'features/legacy/pages/legacy_page.dart';
import 'features/family_tree/pages/family_tree_page.dart';

void main() {
  runApp(const TheCorleoneApp());
}

class TheCorleoneApp extends StatelessWidget {
  const TheCorleoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Corleone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD18A12),
          brightness: Brightness.dark,
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/trilogy': (context) => const TrilogyPage(),
        '/film-detail': (context) => const FilmDetailPage(),
        '/characters': (context) => const CharactersPage(),
        '/personagens-admin': (context) => const PersonagensAdminPage(),
        '/personagens-report': (context) => const PersonagensReportPage(),
        '/director': (context) => const DirectorPage(),
        '/behind-scenes': (context) => const BehindScenesPage(),
        '/legacy': (context) => const LegacyPage(),
        '/family-tree': (context) => const FamilyTreePage(),
      },
    );
  }
}
