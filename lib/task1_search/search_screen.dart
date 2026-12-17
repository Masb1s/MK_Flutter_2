import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'search_history_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  SearchHistoryService? _service;
  final _controller = TextEditingController();
  List<String> _history = const [];

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();
    final service = SearchHistoryService(prefs);
    if (!mounted) return;
    setState(() {
      _service = service;
      _history = service.getAll();
    });
  }

  Future<void> _submit(String value) async {
    final service = _service;
    if (service == null) return;
    await service.add(value);
    if (!mounted) return;
    setState(() => _history = service.getAll());
    _controller.clear();
  }

  Future<void> _remove(String q) async {
    final service = _service;
    if (service == null) return;
    await service.remove(q);
    if (!mounted) return;
    setState(() => _history = service.getAll());
  }

  Future<void> _clearAll() async {
    final service = _service;
    if (service == null) return;
    await service.clear();
    if (!mounted) return;
    setState(() => _history = const []);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Очистити',
            onPressed: _history.isEmpty ? null : _clearAll,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Введіть запит…',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: _submit,
            ),
          ),
          Expanded(
            child: _history.isEmpty
                ? const Center(child: Text('Історія порожня'))
                : ListView.builder(
                    itemCount: _history.length,
                    itemBuilder: (_, i) {
                      final q = _history[i];
                      return ListTile(
                        leading: const Icon(Icons.history),
                        title: Text(q),
                        trailing: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => _remove(q),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}