class CreateUserModel {
  String? name;
  String? email;
  String? password;
  String? confirmPassword;
  String? id;

  CreateUserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.id,
  });

  CreateUserModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    password = json['password'];
    confirmPassword = json['confirmPassword'];
    id = json['uId'];
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'uId': id,
    };
  }
}
