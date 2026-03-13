class VehicleModel {
  String id;
  String code;
  String name;
  String brandId; // Aquí guardamos el ID de la marca

  VehicleModel({required this.id, required this.code, required this.name, required this.brandId});

  factory VehicleModel.fromFirestore(Map<String, dynamic> data, String id) {
    return VehicleModel(
      id: id,
      code: data['code'] ?? '',
      name: data['name'] ?? '',
      brandId: data['brandId'] ?? '',
    );
  }
}