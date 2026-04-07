```markdown
# Flavor Demo — Flutter Environment Configuration

This project demonstrates how to manage different environments (development, staging, production) in
Flutter using a **custom Flavor configuration** approach. The solution is simple, extensible, and
entirely code-based (no extra packages required).

---

## 📱 Flavor Types

| Flavor     | Description                | Typical Base URL               |
|------------|----------------------------|--------------------------------|
| `dev`      | Local / Development        | `https://dev.api.example.com` |
| `staging`  | Testing / Staging          | `https://staging.api.example.com` |
| `prod`     | Production                 | `https://api.example.com`      |

---

## 🚀 How to Run

### 1. Development (dev)

```bash
flutter run -t lib/main_dev.dart
```

### 2. Staging

```bash
flutter run -t lib/main_staging.dart
```

### 3. Production (prod)

```bash
flutter run -t lib/main_prod.dart
```

> **Note:** `main_prod.dart` serves as the common entry point that initializes `FlavorConfig` and
> launches the application.

---

## 🧠 Architecture

### Core Components

| File                 | Role                                                             |
|----------------------|------------------------------------------------------------------|
| `flavor_config.dart` | `Flavor` enum + `FlavorConfig` singleton (baseUrl, name, flavor) |
| `flutter_app.dart`   | Main `MaterialApp` – displays current environment info           |
| `main_dev.dart`      | Dev flavor entry point                                           |
| `main_staging.dart`  | Staging flavor entry point                                       |
| `main_prod.dart`     | Common initialization logic (used by dev/staging)                |

### FlavorConfig Singleton

```dart
FlavorConfig
(
flavor: Flavor.dev,
baseUrl: 'https://dev.api.com',
name
:
'
Development
'
);
```

- `FlavorConfig.instance` – access to configuration
- `FlavorConfig.isDev()`, `isStaging()`, `isProd()` – static helper methods

---

## 🧩 How to Use in Your App

### Example: API Client

```dart

final baseUrl = FlavorConfig.instance.baseUrl;
final apiClient = ApiClient(baseUrl: baseUrl);
```

### Example: UI Label

```dart
Text
('Current environment: 
${FlavorConfig.
instance
.
name
}
'
);
```

### Example: Conditional Logic

```dart
if (FlavorConfig.isProd()) {
// enable crash reporting
} else {
// enable debug logs
}
```

---

## 🛠️ How to Add a New Flavor

1. Add a new value to the `enum Flavor`
2. Create a new `main_*.dart` file
3. Call `mainCommon(flavor: ..., baseUrl: ..., name: ...)`

Example `main_qa.dart`:

```dart
import 'package:flavor_demo/main_prod.dart';

void main() {
  mainCommon(
      flavor: Flavor.qa,
      baseUrl: 'https://qa.api.com',
      name: 'QA'
  );
}
```

---

## 📦 Flutter Version

- **Flutter 3.x** or newer
- Compatible with Dart 3.x

---

## 📄 License

This project is intended for educational/demonstration purposes.

---

## ✨ Why This Approach Is Good

- ✅ No third-party packages required (vanilla Flutter)
- ✅ Easy integration (single singleton class)
- ✅ Works well with CI/CD (flag-driven)
- ✅ Supports `baseUrl`, `name`, and any other custom config values
- ✅ Type-safe enums

