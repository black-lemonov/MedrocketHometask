import 'package:flutter/material.dart';
import 'package:medrocket_home_task/pages/new_document_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const NewDocumentPage());
  }
}
