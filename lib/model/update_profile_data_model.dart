class UpdateProfileDataModel {
  bool? success;
  String? message;
  User? user;

  UpdateProfileDataModel({this.success, this.message, this.user});

  UpdateProfileDataModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? email;
  Null? image;
  String? address;
  String? phone;
  String? fcmToken;
  String? role;

  User(
      {this.id,
        this.name,
        this.email,
        this.image,
        this.address,
        this.phone,
        this.fcmToken,
        this.role});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    image = json['image'];
    address = json['address'];
    phone = json['phone'];
    fcmToken = json['fcmToken'];
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['image'] = this.image;
    data['address'] = this.address;
    data['phone'] = this.phone;
    data['fcmToken'] = this.fcmToken;
    data['role'] = this.role;
    return data;
  }
}
