class UserModel {
  final int? id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? countryCode;
  final String? token;

  const UserModel({
    this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.countryCode,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      name: (json['name'] as String?) ?? (json['username'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      phoneNumber: json['phoneNumber'] as String?,
      countryCode: json['countryCode'] as String?,
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      if (countryCode != null) 'countryCode': countryCode,
      if (token != null) 'token': token,
    };
  }

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? countryCode,
    String? token,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      countryCode: countryCode ?? this.countryCode,
      token: token ?? this.token,
    );
  }
}
