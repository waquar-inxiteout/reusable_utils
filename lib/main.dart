import 'package:flutter/material.dart';
import 'package:reusable_utils/reusable_utils.dart';

void main() {
  runApp(const DemoApp());
}

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'reusable_utils demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const StringUtilsDemoPage(),
    );
  }
}

class StringUtilsDemoPage extends StatefulWidget {
  const StringUtilsDemoPage({super.key});

  @override
  State<StringUtilsDemoPage> createState() => _StringUtilsDemoPageState();
}

class _StringUtilsDemoPageState extends State<StringUtilsDemoPage> {
  final _controller = TextEditingController(text: 'hello flutter world');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final input = _controller.text;
    final results = <String, String>{
      'capitalize': StringUtils.capitalize(input),
      'toTitleCase': StringUtils.toTitleCase(input),
      'toSnakeCase': StringUtils.toSnakeCase(input),
      'toCamelCase': StringUtils.toCamelCase(input),
      'truncate(12)': StringUtils.truncate(input, 12),
      'isBlank': '${StringUtils.isBlank(input)}',
      'isValidEmail': '${StringUtils.isValidEmail(input)}',
    };

    return Scaffold(
      appBar: AppBar(title: const Text('reusable_utils demo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('input'),
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Type some text',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          for (final entry in results.entries)
            Card(
              child: ListTile(
                title: Text(entry.key),
                subtitle: Text(entry.value.isEmpty ? '(empty)' : entry.value),
              ),
            ),
        ],
      ),
    );
  }
}
