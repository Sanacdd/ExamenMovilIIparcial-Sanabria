import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ModelFormScreen extends StatefulWidget {
  const ModelFormScreen({super.key});

  @override
  State<ModelFormScreen> createState() => _ModelFormScreenState();
}

class _ModelFormScreenState extends State<ModelFormScreen> {
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();
  String? _selectedBrandId;

  void _saveModel() async {
    if (_codeController.text.isNotEmpty && _nameController.text.isNotEmpty && _selectedBrandId != null) {
      await FirebaseFirestore.instance.collection('models').add({
        'code': _codeController.text,
        'name': _nameController.text,
        'brandId': _selectedBrandId,
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nuevo Modelo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('brands').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const CircularProgressIndicator();
                return DropdownButtonFormField<String>(
                  hint: const Text("Seleccione una Marca"),
                  initialValue: _selectedBrandId,
                  items: snapshot.data!.docs.map((doc) {
                    return DropdownMenuItem(
                      value: doc.id,
                      child: Text(doc['name']),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => _selectedBrandId = val),
                );
              },
            ),
            TextField(controller: _codeController, decoration: const InputDecoration(labelText: "Código")),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Nombre")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveModel, child: const Text("Guardar"))
          ],
        ),
      ),
    );
  }
}