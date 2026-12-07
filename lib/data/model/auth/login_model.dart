class LoginModel {
  const LoginModel({
    required this.accessToken,
    this.refreshToken,
    this.uid,
    this.phoneNumber,
    this.fullName,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    final token = data['token'] as Map<String, dynamic>;

    return LoginModel(
      accessToken: token['accessToken'] as String,
      refreshToken: token['refreshToken'] as String?,
      uid: data['uid'] as String?,
      phoneNumber: data['phoneNumber'] as String?,
      fullName: data['fullName'] as String?,
    );
  }

  final String accessToken;
  final String? refreshToken;
  final String? uid;
  final String? phoneNumber;
  final String? fullName;
}
