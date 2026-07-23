class MissingPersonModel {
  final int? id;
  final String name;
  final String lastSeen;
  final String contact;
  final String status;

  MissingPersonModel({
    this.id,
    required this.name,
    required this.lastSeen,
    required this.contact,
    required this.status,
  });


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'lastSeen': lastSeen,
      'contact': contact,
      'status': status,
    };
  }


  factory MissingPersonModel.fromMap(Map<String, dynamic> map) {
    return MissingPersonModel(
      id: map['id'],
      name: map['name'] ?? '',
      lastSeen: map['lastSeen'] ?? '',
      contact: map['contact'] ?? '',
      status: map['status'] ?? 'নিখোঁজ',
    );
  }
}