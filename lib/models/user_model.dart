class UserModel {
  final String uid;
  final String userName;
  final String userEmail;
  final String loginType;

  UserModel({
    required this.uid,
    required this.userName,
    required this.userEmail,
    required this.loginType,
  });

  // convert User model to map

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "userName": userName,
      "userEmail": userEmail,
      "loginType": loginType,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      userName: map['userName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      loginType: map['loginType'] ?? '',
    );
  }
}
