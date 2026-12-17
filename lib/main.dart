import 'package:flutter/material.dart';

import 'task1_search/search_screen.dart';
import 'task2_notes/notes_screen.dart';
import 'task3_users/user_api.dart';
import 'task3_users/users_screen.dart';
import 'task4_tests/cart_demo_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Advanced - Модульний контроль 2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeMenuScreen(),
    );
  }
}

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _MenuItem(
        title: 'Завдання 1 - Історія пошуку',
        subtitle: 'SharedPreferences + список історії',
        icon: Icons.search,
        builder: (_) => const SearchScreen(),
      ),
      _MenuItem(
        title: 'Завдання 2 - Нотатки у файлі',
        subtitle: 'JSON-файл у документах, load/save/delete',
        icon: Icons.note_alt_outlined,
        builder: (_) => const NotesScreen(),
      ),
      _MenuItem(
        title: 'Завдання 3 - Користувачі (мережа)',
        subtitle: 'HTTP, таймаут 5с, кеш і офлайн-режим',
        icon: Icons.people_outline,
        builder: (_) => UsersScreen(api: UserApi()),
      ),
      _MenuItem(
        title: 'Завдання 4 - Cart і тести',
        subtitle: 'Демо Cart + unit/widget/MockClient тести',
        icon: Icons.shopping_cart_checkout,
        builder: (_) => const CartDemoScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Модульний контроль 2: Flutter Advanced'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final item = items[i];
          return Card(
            child: ListTile(
              leading: Icon(item.icon, size: 32),
              title: Text(item.title),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: item.builder),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final WidgetBuilder builder;

  _MenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.builder,
  });
}