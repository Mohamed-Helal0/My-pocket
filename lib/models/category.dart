class Category {
  final String id;
  final String name;
  final String? icon;

  Category({required this.id, required this.name, this.icon});

  factory Category.fromMap(String id, Map<String, dynamic> data) {
    return Category(
      id: id,
      name: data['name'],
      icon: data['icon'],
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'icon': icon,
      };
}
