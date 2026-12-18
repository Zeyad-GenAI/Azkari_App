class UserModel {
  String fullName;
  String email;
  String phone;
  String city;
  String profileImagePath;

  UserModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.city,
    this.profileImagePath = '',
  });
}
