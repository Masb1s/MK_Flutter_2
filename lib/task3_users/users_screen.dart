import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'user.dart';
import 'user_api.dart';

enum _Status { loading, error, empty, data }

class UsersScreen extends StatefulWidget {
  final UserApi api;
  const UsersScreen({super.key, required this.api});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  static const String _cacheKey = 'users_cache_v1';

  _Status _status = _Status.loading;
  List<User> _users = const [];
  String? _error;
  bool _fromCache = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _status = _Status.loading;
      _error = null;
      _fromCache = false;
    });

    try {
      final users = await widget.api.fetchUsers();
      await _writeCache(users);
      if (!mounted) return;
      setState(() {
        _users = users;
        _fromCache = false;
        _status = users.isEmpty ? _Status.empty : _Status.data;
      });
    } catch (e) {
      final cached = await _readCache();
      if (!mounted) return;
      if (cached.isNotEmpty) {
        setState(() {
          _users = cached;
          _fromCache = true;
          _status = _Status.data;
        });
      } else {
        setState(() {
          _error = e.toString();
          _status = _Status.error;
        });
      }
    }
  }

  Future<void> _writeCache(List<User> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _cacheKey,
      jsonEncode(users.map((u) => u.toJson()).toList()),
    );
  }

  Future<List<User>> _readCache() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return const [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return const [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Користувачі'),
        actions: [
          if (_fromCache)
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Chip(
                avatar: Icon(Icons.cloud_off, size: 18),
                label: Text('кеш'),
              ),
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    switch (_status) {
      case _Status.loading:
        return const Center(child: CircularProgressIndicator());

      case _Status.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off, size: 48),
                const SizedBox(height: 8),
                Text(_error ?? 'Помилка', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _load,
                  child: const Text('Повторити'),
                ),
              ],
            ),
          ),
        );

      case _Status.empty:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Список порожній'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _load,
                child: const Text('Повторити'),
              ),
            ],
          ),
        );

      case _Status.data:
        return RefreshIndicator(
          onRefresh: _load,
          child: ListView.builder(
            itemCount: _users.length,
            itemBuilder: (_, i) {
              final u = _users[i];
              return ListTile(
                leading: CircleAvatar(child: Text('${u.id}')),
                title: Text(u.name),
                subtitle: Text(
                  '${u.email}\n${u.address.street}, ${u.address.city}',
                ),
                isThreeLine: true,
              );
            },
          ),
        );
    }
  }
}