
class UserReqModel {
  int? userId;
  int? id;
  String? title;
  String? body;

  bool isRead;
  int remainingTime;

  UserReqModel({
    this.userId,
    this.id,
    this.title,
    this.body,
    this.isRead = false,
    this.remainingTime = 0,
  });

  UserReqModel.fromJson(Map<String, dynamic> json)
      : userId = json['userId'],
        id = json['id'],
        title = json['title'],
        body = json['body'],
        isRead = json['isRead'] ?? false,
        remainingTime = json['remainingTime'] ?? 0;

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
      'isRead': isRead,
      'remainingTime': remainingTime,
    };
  }
}
