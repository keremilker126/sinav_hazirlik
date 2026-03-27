import 'package:flutter/material.dart';
import '../models/bilgisayar.dart';
import '../services/bilgisayar_service.dart';
import 'bilgisayar_form_page.dart';

class BilgisayarListPage extends StatefulWidget {
  const BilgisayarListPage({super.key});

  @override
  _BilgisayarListPageState createState() => _BilgisayarListPageState();
}

class _BilgisayarListPageState extends State<BilgisayarListPage> {
  final BilgisayarService service = BilgisayarService();
  List<Bilgisayar> liste = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _fetchBilgisayarlar();
  }

  Future<void> _fetchBilgisayarlar() async {
    setState(() => loading = true);
    try {
      liste = await service.getAll();
    } catch (e) {
      // hata mesajı yok
    }
    setState(() => loading = false);
  }

  Future<void> _deleteBilgisayar(int id) async {
    await service.delete(id);
    _fetchBilgisayarlar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bilgisayar Listesi')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: liste.length,
              itemBuilder: (context, index) {
                final b = liste[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(b.ad),
                    subtitle: Text('${b.cpu}, ${b.ram}, ${b.gpu}, ${b.disk}GB, ₺${b.fiyat}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => BilgisayarFormPage(bilgisayar: b)),
                            );
                            _fetchBilgisayarlar();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteBilgisayar(b.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const BilgisayarFormPage()),
          );
          _fetchBilgisayarlar();
        },
      ),
    );
  }
}