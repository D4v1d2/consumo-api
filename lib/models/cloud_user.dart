class CloudUser {
  final int id;
  final String name;
  final String email;

  CloudUser({required this.id, required this.name, required this.email});

  factory CloudUser.fromJson(Map<String, dynamic> json) {
    return CloudUser(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? 'Sin nombre',
      email: (json['email'] as String?) ?? 'Sin correo',
    );
  }
}
