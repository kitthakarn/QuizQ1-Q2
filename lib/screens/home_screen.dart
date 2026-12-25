import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log and is the only owner of the book list.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return; // null = pressed Back
    setState(() => _books.add(book));
  }

  Future<void> _openDetail(Book book) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || done != true) return;
    setState(() => book.finished = true);
  }

  Widget _row(Book book) {
    return InkWell(
      onTap: () => _openDetail(book),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${book.pages}')),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                book.title,
                style: book.finished
                    ? const TextStyle(decoration: TextDecoration.lineThrough)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Icon(book.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final finished = _books.where((b) => b.finished).length;
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Text('อ่านจบ $finished/${_books.length} เล่ม'),
          Expanded(
            child: _books.isEmpty
                ? const Center(
                    child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'),
                  )
                : ListView(children: [for (final b in _books) _row(b)]),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
