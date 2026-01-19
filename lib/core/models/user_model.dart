class UserModel {
  String? name;
  String? email;
  String? imageUrl;
  String? cover;
  String? bio;
  String? uId;

  UserModel({
    this.name,
    this.email,
    this.imageUrl,
    this.cover,
    this.bio,
    this.uId,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    imageUrl = json['imageUrl'];
    cover = json['cover'];
    bio = json['bio'];
    uId = json['uId'];
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'imageUrl': imageUrl,
      'cover': cover,
      'bio': bio,
      'uId': uId,
    };
  }
}
