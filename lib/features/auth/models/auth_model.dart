class UserModel {
  final String id;
  final String? name;
  final String employeeId;
  final String? email;
  final String? mobile;
  final String role;
  final String? designation;

  UserModel({
    required this.id,
    this.name,
    required this.employeeId,
    this.email,
    this.mobile,
    required this.role,
    this.designation,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Some APIs nest the data under more keys
    final effectiveJson = json['employeeId'] is Map ? json['employeeId'] : json;

    return UserModel(
      id: effectiveJson['_id'] ?? effectiveJson['id'] ?? '',
      name: effectiveJson['name'],
      employeeId: effectiveJson['employeeId']?.toString() ?? '',
      email: effectiveJson['email'],
      mobile: effectiveJson['mobile']?.toString(),
      role: effectiveJson['role'] ?? 'User',
      designation: effectiveJson['designation'],
    );
  }
}

class LoginResponse {
  final String? token;
  final String? message;
  final UserModel? user;

  LoginResponse({this.token, this.message, this.user});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'],
      message: json['message'],
      user: json['data'] != null ? UserModel.fromJson(json['data']) : null,
    );
  }
}
