import 'package:flutter/material.dart';
import '../models/bilgisayar.dart';
import '../services/bilgisayar_service.dart';

class BilgisayarFormPage extends StatefulWidget {
  final Bilgisayar? bilgisayar;
  const BilgisayarFormPage({super.key, this.bilgisayar});

  @override
  _BilgisayarFormPageState createState() => _BilgisayarFormPageState();
}

class _BilgisayarFormPageState extends State<BilgisayarFormPage> {
  final _formKey = GlobalKey<FormState>();
  final BilgisayarService service = BilgisayarService();

  late TextEditingController adController;
  late TextEditingController ramController;
  late TextEditingController cpuController;
  late TextEditingController gpuController;
  late TextEditingController diskController;
  late TextEditingController fiyatController;

  @override
  void initState() {
    super.initState();
    adController = TextEditingController(text: widget.bilgisayar?.ad ?? '');
    ramController = TextEditingController(text: widget.bilgisayar?.ram ?? '');
    cpuController = TextEditingController(text: widget.bilgisayar?.cpu ?? '');
    gpuController = TextEditingController(text: widget.bilgisayar?.gpu ?? '');
    diskController = TextEditingController(text: widget.bilgisayar?.disk.toString() ?? '');
    fiyatController = TextEditingController(text: widget.bilgisayar?.fiyat.toString() ?? '');
  }

  @override
  void dispose() {
    adController.dispose();
    ramController.dispose();
    cpuController.dispose();
    gpuController.dispose();
    diskController.dispose();
    fiyatController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final b = Bilgisayar(
      id: widget.bilgisayar?.id,
      ad: adController.text,
      ram: ramController.text,
      cpu: cpuController.text,
      gpu: gpuController.text,
      disk: int.parse(diskController.text),
      fiyat: double.parse(fiyatController.text),
    );

    if (widget.bilgisayar == null) {
      await service.create(b);
    } else {
      await service.update(b);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.bilgisayar == null ? 'Yeni Bilgisayar' : 'Bilgisayar Güncelle'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: adController, decoration: const InputDecoration(labelText: 'Ad'), validator: (v) => v!.isEmpty ? 'Boş olamaz' : null),
              TextFormField(controller: ramController, decoration: const InputDecoration(labelText: 'RAM'), validator: (v) => v!.isEmpty ? 'Boş olamaz' : null),
              TextFormField(controller: cpuController, decoration: const InputDecoration(labelText: 'CPU'), validator: (v) => v!.isEmpty ? 'Boş olamaz' : null),
              TextFormField(controller: gpuController, decoration: const InputDecoration(labelText: 'GPU'), validator: (v) => v!.isEmpty ? 'Boş olamaz' : null),
              TextFormField(controller: diskController, decoration: const InputDecoration(labelText: 'Disk (GB)'), keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Boş olamaz' : null),
              TextFormField(controller: fiyatController, decoration: const InputDecoration(labelText: 'Fiyat'), keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Boş olamaz' : null),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _save, child: Text(widget.bilgisayar == null ? 'Kaydet' : 'Güncelle')),
            ],
          ),
        ),
      ),
    );
  }
}