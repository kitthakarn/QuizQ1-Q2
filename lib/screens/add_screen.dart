import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

/// Add: a Form with two fields. Save pops a new Book back to Home.
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _pages = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _pages.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final book = Book(_title.text.trim(), int.parse(_pages.text.trim()));
    Navigator.pop(context, book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
              validator: validateTitle,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _pages,
              decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
              keyboardType: TextInputType.number,
              validator: validatePages,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('บันทึก')),
          ],
        ),
      ),
    );
  }
}
