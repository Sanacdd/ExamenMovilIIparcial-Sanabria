import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class VehicleFormScreen extends StatefulWidget {
  const VehicleFormScreen({super.key});

  @override
  _VehicleFormScreenState createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends State<VehicleFormScreen> {
  final _plateController = TextEditingController();
  final _descController = TextEditingController();
  
  String? _selectedModelId;
  String? _selectedFuel;
  String? _selectedType;

  // Listas requeridas por el examen
  final List<String> _fuels = ['Gasolina', 'Diesel'];
  final List<String> _types = ['Turismo', 'SUV', 'Pick Up', 'Hatchback', 'Camioneta'];

  void _saveVehicle() async {
    if (_selectedModelId != null && _selectedFuel != null && _selectedType != null) {
      await FirebaseFirestore.instance.collection('vehicles').add({
        'plate': _plateController.text,
        'modelId': _selectedModelId,
        'description': _descController.text,
        'fuelType': _selectedFuel,
        'vehicleType': _selectedType,
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registrar Vehículo")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TextField(controller: _plateController, decoration: InputDecoration(labelText: "Placa")),
          
          // Selector de Modelo (desde Firebase)
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('models').snapshots(),
            builder: (context, snap) {
              if (!snap.hasData) return LinearProgressIndicator();
              return DropdownButtonFormField<String>(
                hint: Text("Seleccione Modelo"),
                items: snap.data!.docs.map((d) => DropdownMenuItem(value: d.id, child: Text(d['name']))).toList(),
                onChanged: (val) => setState(() => _selectedModelId = val),
              );
            },
          ),

          // Selector de Combustible
          DropdownButtonFormField<String>(
            hint: Text("Tipo de Combustible"),
            items: _fuels.map((f) => DropdownMenuItem(value: f, child: Text(f))).toList(),
            onChanged: (val) => setState(() => _selectedFuel = val),
          ),

          // Selector de Tipo de Vehículo
          DropdownButtonFormField<String>(
            hint: Text("Tipo de Vehículo"),
            items: _types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (val) => setState(() => _selectedType = val),
          ),

          TextField(controller: _descController, decoration: InputDecoration(labelText: "Descripción")),
          SizedBox(height: 20),
          ElevatedButton(onPressed: _saveVehicle, child: Text("Guardar Vehículo")),
        ],
      ),
    );
  }
}