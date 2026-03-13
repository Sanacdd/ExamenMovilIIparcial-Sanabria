class Brand {
  String id;
  String code;
  String name;

  Brand({required this.id, required this.code, required this.name});

  factory Brand.fromFirestore(Map<String, dynamic> data, String id) {
    return Brand(
      id: id,
      code: data['code'] ?? '',
      name: data['name'] ?? '',
    );
  }
}