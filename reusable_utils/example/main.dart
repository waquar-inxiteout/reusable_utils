// ignore_for_file: avoid_print


import 'package:reusable_utils/reusable_utils.dart';

void main() {
  print(StringUtils.capitalize('hello flutter')); // Hello flutter
  print(StringUtils.toTitleCase('hello FLUTTER world')); // Hello Flutter World
  print(StringUtils.toSnakeCase('userFirstName')); // user_first_name
  print(StringUtils.toCamelCase('user_first_name')); // userFirstName
  print(StringUtils.truncate('Hello Flutter', 8)); // Hello...
  print(StringUtils.isBlank('   ')); // true
  print(StringUtils.isValidEmail('dev@example.com')); // true
}
