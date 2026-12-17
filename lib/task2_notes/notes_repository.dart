import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'note.dart';

class NotesRepositoryException implements Exception {
  final String message;
  NotesRepositoryException(this.message);

  @override
  String toString() => 'NotesRepositoryException: $message';
}

class NotesRepository {
  static const String _fileName = 'notes.json';

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<List<Note>> load() async {
    try {
      final file = await _file();
      if (!await file.exists()) return <Note>[];
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) return <Note>[];

      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        throw NotesRepositoryException('Корінь JSON має бути списком');
      }
      return decoded
          .whereType<Map<String, dynamic>>()
          .map((e) => Note.fromJson(e))
          .toList();
    } on NotesRepositoryException {
      rethrow;
    } on FormatException catch (e) {
      throw NotesRepositoryException('Пошкоджений JSON: ${e.message}');
    } on FileSystemException catch (e) {
      throw NotesRepositoryException('Помилка файлової системи: ${e.message}');
    } catch (e) {
      throw NotesRepositoryException('Помилка читання: $e');
    }
  }

  Future<void> save(Note note) async {
    final notes = await load();
    final idx = notes.indexWhere((n) => n.id == note.id);
    if (idx >= 0) {
      notes[idx] = note;
    } else {
      notes.add(note);
    }
    await _writeAll(notes);
  }

  Future<void> delete(String id) async {
    final notes = await load();
    notes.removeWhere((n) => n.id == id);
    await _writeAll(notes);
  }

  Future<void> _writeAll(List<Note> notes) async {
    try {
      final file = await _file();
      final payload = notes.map((n) => n.toJson()).toList();
      await file.writeAsString(jsonEncode(payload));
    } on FileSystemException catch (e) {
      throw NotesRepositoryException('Помилка запису: ${e.message}');
    } catch (e) {
      throw NotesRepositoryException('Помилка запису: $e');
    }
  }
}