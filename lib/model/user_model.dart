class UserModel {
  bool? success;
  String? token;
  User? user;

  UserModel({this.success, this.token, this.user});

  UserModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    token = json['token'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = this.success;
    data['token'] = this.token;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }

  @override
  String toString() {
    return 'UserModel{success: $success, token: $token, user: $user}';
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? password;
  String? address;
  String? role;
  bool? googleLogin;
  var image;

  User({
    this.id,
    this.name,
    this.email,
    this.password,
    this.address,
    this.role,
    this.googleLogin,
    this.image,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    address = json['address'];
    role = json['role'];
    googleLogin = json['googleLogin'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['password'] = this.password;
    data['address'] = this.address;
    data['role'] = this.role;
    data['googleLogin'] = this.googleLogin;
    data['image'] = this.image;
    return data;
  }

  @override
  String toString() {
    return 'User{id: $id, name: $name, email: $email, password: $password, address: $address, role: $role, googleLogin: $googleLogin, image: $image}';
  }
}