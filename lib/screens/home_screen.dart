import 'package:flutter/material.dart';
import 'brands/brand_list_screen.dart';
import 'models/model_list_screen.dart'; 
import 'vehicles/vehicle_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Concesionaria - Examen II"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _menuButton(context, "Gestión de Marcas", Icons.branding_watermark, BrandListScreen()),
            const SizedBox(height: 15),
            _menuButton(context, "Gestión de Modelos", Icons.directions_car, ModelListScreen()),
            const SizedBox(height: 15),
            _menuButton(context, "Inventario de Vehículos", Icons.minor_crash, VehicleListScreen()),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String title, IconData icon, Widget screen) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 20),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      icon: Icon(icon, size: 28),
      label: Text(title),
      onPressed: () => Navigator.push(
        context, 
        MaterialPageRoute(builder: (context) => screen),
      ),
    );
  }
}