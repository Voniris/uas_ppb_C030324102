class AppUser {
  final int id;
  final String firstName;
  final String? lastName;
  final String? companyName;
  final String email;
  final String role;

  AppUser({
    required this.id,
    required this.firstName,
    this.lastName,
    this.companyName,
    required this.email,
    required this.role,
  });

  String get name => '$firstName ${lastName ?? ''}'.trim();
  bool get isAdmin => role == 'admin';

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'],
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'],
      companyName: json['company_name'],
      email: json['email'] ?? '',
      role: json['role'] ?? 'client',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'first_name': firstName,
        'last_name': lastName,
        'company_name': companyName,
        'email': email,
        'role': role,
      };
}
