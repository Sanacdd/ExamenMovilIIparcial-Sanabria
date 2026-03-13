import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'vehicle_form_screen.dart';

class VehicleListScreen extends StatelessWidget {
  const VehicleListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Inventario de Vehículos")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('vehicles').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var v = snapshot.data!.docs[index];
              return Card(
                margin: EdgeInsets.all(8),
                child: FutureBuilder<DocumentSnapshot>(
                  future: FirebaseFirestore.instance.collection('models').doc(v['modelId']).get(),
                  builder: (context, modelSnap) {
                    if (!modelSnap.hasData) return ListTile(title: Text("Cargando..."));
                    
                    var modelData = modelSnap.data!;
                    return FutureBuilder<DocumentSnapshot>(
                      future: FirebaseFirestore.instance.collection('brands').doc(modelData['brandId']).get(),
                      builder: (context, brandSnap) {
                        String brandName = brandSnap.hasData ? brandSnap.data!['name'] : "...";
                        return ListTile(
                          title: Text("Placa: ${v['plate']} - $brandName ${modelData['name']}"),
                          subtitle: Text("Tipo: ${v['vehicleType']} | Motor: ${v['fuelType']}\n${v['description']}"),
                          isThreeLine: true,
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => v.reference.delete(),
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => VehicleFormScreen())),
        child: Icon(Icons.add),
      ),
    );
  }
}