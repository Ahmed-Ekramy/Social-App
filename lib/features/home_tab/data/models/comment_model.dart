class CommentModel {
  String? commentId;
  String? postId;
  String? uId;
  String? name;
  String? userImage;
  String? text;
  String? dateTime;

  CommentModel({
    required this.commentId,
    required this.postId,
    required this.uId,
    required this.name,
    required this.userImage,
    required this.text,
    required this.dateTime,
  });

  CommentModel.fromJson(Map<String, dynamic> json, {String? id}) {
    commentId = id ?? json['commentId'];
    postId = json['postId'];
    uId = json['uId'];
    name = json['name'];
    userImage = json['userImage'];
    text = json['text'];
    dateTime = json['dateTime'];
  }

  Map<String, dynamic> toJson() {
    return {
      'commentId': commentId,
      'postId': postId,
      'uId': uId,
      'name': name,
      'userImage': userImage,
      'text': text,
      'dateTime': dateTime,
    };
  }
}
