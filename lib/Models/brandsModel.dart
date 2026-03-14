class Brands {
  final String name;
  final String description;
  final String image;

  Brands({
    required this.name,
    required this.description,
    required this.image,
  });

  factory Brands.fromFirestore(Map<String, dynamic> data) {
    return Brands(
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      image: data['image'] ?? '',
    );
  }
}