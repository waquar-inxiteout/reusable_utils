import 'package:flutter_test/flutter_test.dart';
import 'package:reusable_utils/reusable_utils.dart';

void main() {
  group('capitalize', () {
    test('upper-cases the first character only', () {
      expect(StringUtils.capitalize('hello flutter'), 'Hello flutter');
    });
    test('returns empty string unchanged', () {
      expect(StringUtils.capitalize(''), '');
    });
    test('leaves an already capitalized string unchanged', () {
      expect(StringUtils.capitalize('Dart'), 'Dart');
    });
  });

  group('toTitleCase', () {
    test('capitalizes each word and normalizes the rest', () {
      expect(
        StringUtils.toTitleCase('hello FLUTTER world'),
        'Hello Flutter World',
      );
    });
    test('collapses extra whitespace', () {
      expect(StringUtils.toTitleCase('  hello   world  '), 'Hello World');
    });
    test('returns empty string for blank input', () {
      expect(StringUtils.toTitleCase('   '), '');
    });
  });

  group('toSnakeCase', () {
    test('converts camelCase', () {
      expect(StringUtils.toSnakeCase('userFirstName'), 'user_first_name');
    });
    test('converts spaced and kebab words', () {
      expect(StringUtils.toSnakeCase('Hello World'), 'hello_world');
      expect(StringUtils.toSnakeCase('hello-world'), 'hello_world');
    });
  });

  group('toCamelCase', () {
    test('converts snake_case', () {
      expect(StringUtils.toCamelCase('user_first_name'), 'userFirstName');
    });
    test('converts spaced words', () {
      expect(StringUtils.toCamelCase('Hello World'), 'helloWorld');
    });
    test('returns empty string for empty input', () {
      expect(StringUtils.toCamelCase(''), '');
    });
  });

  group('truncate', () {
    test('adds ellipsis when text is cut', () {
      expect(StringUtils.truncate('Hello Flutter', 8), 'Hello...');
    });
    test('returns short text unchanged', () {
      expect(StringUtils.truncate('Hi', 8), 'Hi');
    });
    test('supports a custom ellipsis', () {
      expect(StringUtils.truncate('Hello Flutter', 6, ellipsis: '…'), 'Hello…');
    });
    test('cuts without ellipsis when maxLength is too small for it', () {
      expect(StringUtils.truncate('Hello', 2), 'He');
    });
    test('throws on negative maxLength', () {
      expect(() => StringUtils.truncate('Hello', -1), throwsArgumentError);
    });
  });

  group('isBlank', () {
    test('is true for null, empty and whitespace', () {
      expect(StringUtils.isBlank(null), isTrue);
      expect(StringUtils.isBlank(''), isTrue);
      expect(StringUtils.isBlank('  \n\t'), isTrue);
    });
    test('is false for text', () {
      expect(StringUtils.isBlank(' a '), isFalse);
    });
  });

  group('isValidEmail', () {
    test('accepts well-formed addresses', () {
      expect(StringUtils.isValidEmail('dev@example.com'), isTrue);
      expect(StringUtils.isValidEmail('first.last+tag@mail.co.in'), isTrue);
    });
    test('rejects malformed addresses', () {
      expect(StringUtils.isValidEmail('dev@'), isFalse);
      expect(StringUtils.isValidEmail('dev.example.com'), isFalse);
      expect(StringUtils.isValidEmail('dev@example'), isFalse);
      expect(StringUtils.isValidEmail(''), isFalse);
    });
  });
}
