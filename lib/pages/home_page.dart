import 'package:flutter/material.dart';
import 'bilgisayar_list_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bilgisayar Yönetim')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BilgisayarListPage()),
            );
          },
          child: Card(
            elevation: 5,
            margin: const EdgeInsets.all(20),
            child: Container(
              width: 300,
              height: 150,
              padding: const EdgeInsets.all(20),
              child: const Center(
                child: Text(
                  'Bilgisayarlar',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}