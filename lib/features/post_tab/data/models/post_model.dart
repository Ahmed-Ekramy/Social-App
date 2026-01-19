class PostModel {
  String? name;
  String? userImage;
  String? postImage;
  String? textPost;
  String? dateTime;
  String? id;
  String? postId;
  int? likesCount;
  int? commentsCount;
  bool? isLiked;

  PostModel({
    required this.name,
    required this.userImage,
    required this.postImage,
    required this.textPost,
    required this.dateTime,
    required this.id,
    this.postId,
    this.likesCount,
    this.commentsCount,
    this.isLiked,
  });

  PostModel.fromJson(Map<String, dynamic> json, {String? postId, int? likesCount, int? commentsCount, bool? isLiked}) {
    name = json['name'];
    userImage = json['userImage'];
    postImage = json['postImage'];
    textPost = json['textPost'];
    dateTime = json['dateTime'];
    id = json['uId'];
    this.postId = postId;
    this.likesCount = likesCount;
    this.commentsCount = commentsCount;
    this.isLiked = isLiked;
  }



  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'userImage': userImage,
      'postImage': postImage,
      'textPost': textPost,
      'dateTime': dateTime,
      'uId': id,
    };
  }
}