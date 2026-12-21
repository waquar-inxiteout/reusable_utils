# reusable_utils

Small, well-tested string helpers for Flutter and Dart apps.

## Features

| Method | Example | Result |
|---|---|---|
| `capitalize` | `'hello flutter'` | `'Hello flutter'` |
| `toTitleCase` | `'hello FLUTTER world'` | `'Hello Flutter World'` |
| `toSnakeCase` | `'userFirstName'` | `'user_first_name'` |
| `toCamelCase` | `'user_first_name'` | `'userFirstName'` |
| `truncate` | `('Hello Flutter', 8)` | `'Hello...'` |
| `isBlank` | `'   '` | `true` |
| `isValidEmail` | `'dev@example.com'` | `true` |

Works on every platform Flutter supports. No platform-specific code.

## Installation

```yaml
dependencies:
  reusable_utils: ^1.0.0
```

Then run:

```sh
flutter pub get
```

## Usage

```dart
import 'package:reusable_utils/reusable_utils.dart';

final title = StringUtils.capitalize('hello flutter'); // 'Hello flutter'
final short = StringUtils.truncate('A very long headline', 10); // 'A very ...'

if (!StringUtils.isValidEmail(input)) {
  // show a validation error
}
```

See [`example/main.dart`](example/main.dart) for every method.

## License

See [LICENSE](LICENSE).
