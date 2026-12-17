# Модульний контроль 2 — Flutter Advanced

**Дисципліна:** Програмування для мобільних платформ  
**Змістовий модуль 2:** Flutter Advanced (Теми 9–12)  
**Проєкт:** `flutter_application_1`

## Опис проєкту

Проєкт містить виконання 4 практичних завдань модульного контролю №2 та набір тестів. Усі завдання об’єднані в головне меню (`lib/main.dart`).

## Практичні завдання

### Завдання 1 — Історія пошуку (`lib/task1_search/`)

- `SearchHistoryService` на базі `SharedPreferences`.
- Методи: `add`, `getAll`, `remove`, `clear`.
- Порожні запити ігноруються, дублікати піднімаються на початок, зберігається не більше 10 записів.
- Екран `SearchScreen` із полем пошуку та списком історії; дані зберігаються після перезапуску.

### Завдання 2 — Нотатки у файлі (`lib/task2_notes/`)

- Модель `Note` (`id`, `title`, `body`, `updatedAt`) з `toJson` / `fromJson`.
- `NotesRepository`: `load()`, `save(Note note)`, `delete(String id)`.
- Зберігання у `notes.json` у директорії документів (`path_provider`).
- Відсутній файл — порожній список; пошкоджений JSON — зрозуміла помилка без падіння застосунку.
- Екран `NotesScreen` для створення, перегляду та видалення нотаток.

### Завдання 3 — Мережа та офлайн-режим (`lib/task3_users/`)

- Завантаження користувачів з `https://jsonplaceholder.typicode.com/users`.
- Моделі `User` і `Address` із `fromJson` / `toJson`.
- `UserApi`: таймаут 5 секунд, перевірка статус-коду, обробка помилок.
- Стани екрана `UsersScreen`: `loading`, `error` (з кнопкою «Повторити»), `empty`, `data`.
- Кешування останньої успішної відповіді у `SharedPreferences` та показ кешу за відсутності мережі.

### Завдання 4 — Тести (`test/`)

- `cart_test.dart` — 4 unit-тести для `Cart` (включно з `ArgumentError`).
- `search_screen_test.dart` — widget-тест екрана пошуку.
- `user_api_test.dart` — тести `UserApi` з `MockClient` (200 і 500).
- Разом: 8 тестів.

## Структура проєкту

```text
lib/
  main.dart
  cart.dart
  task1_search/
    search_history_service.dart
    search_screen.dart
  task2_notes/
    note.dart
    notes_repository.dart
    notes_screen.dart
  task3_users/
    user.dart
    user_api.dart
    users_screen.dart
  task4_tests/
    cart_demo_screen.dart
test/
  cart_test.dart
  search_screen_test.dart
  user_api_test.dart
pubspec.yaml
README.md
```
## Запуск

```bash
flutter pub get
flutter run
```

Для Завдання 2 (робота з файловою системою через path_provider) запускати на Android-емуляторі / пристрої або Windows, а не в Chrome (Web):

```bash
flutter run -d windows
```

## Тестування

flutter test

### Очікуваний результат: +8: All tests passed!

# Використання ШІ

Назва інструменту ШІ:
DeepSeek

Мета використання:
Використовувався для пояснення концепцій Flutter/Dart, генерації початкових шаблонів коду для практичних завдань, допомоги у написанні тестів (unit, widget, MockClient) та пошуку помилок у реалізації.

Текст запиту (промпт):
“Реалізуй шаблон NotesRepository для збереження списку нотаток у JSON-файлі через path_provider з обробкою пошкодженого JSON”
“Напиши unit-тести для класу Cart, widget-тест SearchScreen та тести UserApi з MockClient”

Який саме фрагмент згенерованого контенту був використаний:
Використано згенеровані шаблони класів сервісів, моделей, та при написанні README.md

Опис власного інтелектуального внеску:
Проаналізовано умови завдань, переписана більша частина коду після ШІ, інтегровано код у проєкт flutter_application_1, налаштовано залежності в pubspec.yaml, виправлено помилки (зокрема unmodifiable list у SearchHistoryService), перевірено роботу екранів на емуляторі та запущено тести (8/8 успішно).

