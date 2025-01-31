class BattaryModel {
  bool? success;
  List<Batteries>? batteries;

  BattaryModel({this.success, this.batteries});

  BattaryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['batteries'] != null) {
      batteries = <Batteries>[];
      json['batteries'].forEach((v) {
        batteries!.add(Batteries.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (batteries != null) {
      data['batteries'] = batteries!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  String toString() {
    return 'BattaryModel(success: $success, batteries: $batteries)';
  }
}

class Batteries {
  int? id;
  String? name;
  String? serialNumber;
  String? image;
  String? purchaseDate;
  int? userId;
  String? status;
  User? user;
  WarrantyLeft? warrantyLeft;

  Batteries({
    this.id,
    this.name,
    this.serialNumber,
    this.image,
    this.purchaseDate,
    this.userId,
    this.status,
    this.user,
    this.warrantyLeft,
  });

  Batteries.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    serialNumber = json['serialNumber'];
    image = json['image'];
    purchaseDate = json['purchaseDate'];
    userId = json['userId'];
    status = json['status'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    warrantyLeft = json['warranty_left'] != null
        ? WarrantyLeft.fromJson(json['warranty_left'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['serialNumber'] = serialNumber;
    data['image'] = image;
    data['purchaseDate'] = purchaseDate;
    data['userId'] = userId;
    data['status'] = status;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (warrantyLeft != null) {
      data['warranty_left'] = warrantyLeft!.toJson();
    }
    return data;
  }

  @override
  String toString() {
    return 'Batteries(id: $id, name: $name, serialNumber: $serialNumber, image: $image, purchaseDate: $purchaseDate, userId: $userId, status: $status, user: $user, warrantyLeft: $warrantyLeft)';
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? image;

  User({this.id, this.name, this.email, this.image});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['image'] = image;
    return data;
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, image: $image)';
  }
}

class WarrantyLeft {
  int? month;
  int? day;
  int? percentage;

  WarrantyLeft({this.month, this.day, this.percentage});

  WarrantyLeft.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    day = json['day'];
    percentage = json['percentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['month'] = month;
    data['day'] = day;
    data['percentage'] = percentage;
    return data;
  }

  @override
  String toString() {
    return 'WarrantyLeft(month: $month, day: $day, percentage: $percentage)';
  }
}
