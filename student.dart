class Student {
  String name;
  String email;

  Student({required this.name, required this.email});

  Map<String, dynamic> toMap() {
    return {'name': name, 'email': email};
  }
}
