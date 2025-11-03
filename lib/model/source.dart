class Source {
  final String? id;
  final String name;

  Source({required this.id, required this.name});

  factory Source.fromMap(Map<String, dynamic> json) {
    return Source(id: json['id'], name: json['name']);
  }
}
