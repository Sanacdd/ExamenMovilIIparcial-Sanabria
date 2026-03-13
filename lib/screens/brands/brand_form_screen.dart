import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BrandFormScreen extends StatefulWidget {
  const BrandFormScreen({super.key});

  @override
  _BrandFormScreenState createState() => _BrandFormScreenState();
}

class _BrandFormScreenState extends State<BrandFormScreen> {
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();

  void _saveBrand() async {
    if (_codeController.text.isNotEmpty && _nameController.text.isNotEmpty) {
      await FirebaseFirestore.instance.collection('brands').add({
        'code': _codeController.text,
        'name': _nameController.text,
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nueva Marca")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _codeController, decoration: InputDecoration(labelText: "Código")),
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "Nombre de Marca")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _saveBrand, child: Text("Guardar"))
          ],
        ),
      ),
    );
  }
}