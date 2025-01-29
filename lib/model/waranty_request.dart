class WarentyRequestModel {
  bool? success;
  List<Warranties>? warranties;

  WarentyRequestModel({this.success, this.warranties});

  WarentyRequestModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['warranties'] != null) {
      warranties = <Warranties>[];
      json['warranties'].forEach((v) {
        warranties!.add(new Warranties.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.warranties != null) {
      data['warranties'] = this.warranties!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Warranties {
  int? id;
  String? serialNumber;
  String? image;
  int? batteryId;
  int? userId;
  String? requestDate;
  String? status;
  Battery? battery;
  User? user;

  Warranties(
      {this.id,
        this.serialNumber,
        this.image,
        this.batteryId,
        this.userId,
        this.requestDate,
        this.status,
        this.battery,
        this.user});

  Warranties.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serialNumber = json['serialNumber'];
    image = json['image'];
    batteryId = json['batteryId'];
    userId = json['userId'];
    requestDate = json['requestDate'];
    status = json['status'];
    battery =
    json['battery'] != null ? new Battery.fromJson(json['battery']) : null;
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['serialNumber'] = this.serialNumber;
    data['image'] = this.image;
    data['batteryId'] = this.batteryId;
    data['userId'] = this.userId;
    data['requestDate'] = this.requestDate;
    data['status'] = this.status;
    if (this.battery != null) {
      data['battery'] = this.battery!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class Battery {
  int? id;
  String? name;
  String? serialNumber;
  String? image;
  String? purchaseDate;
  int? userId;
  String? status;
  WarrantyLeft? warrantyLeft;

  Battery(
      {this.id,
        this.name,
        this.serialNumber,
        this.image,
        this.purchaseDate,
        this.userId,
        this.status,
        this.warrantyLeft});

  Battery.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    serialNumber = json['serialNumber'];
    image = json['image'];
    purchaseDate = json['purchaseDate'];
    userId = json['userId'];
    status = json['status'];
    warrantyLeft = json['warranty_left'] != null
        ? new WarrantyLeft.fromJson(json['warranty_left'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['serialNumber'] = this.serialNumber;
    data['image'] = this.image;
    data['purchaseDate'] = this.purchaseDate;
    data['userId'] = this.userId;
    data['status'] = this.status;
    if (this.warrantyLeft != null) {
      data['warranty_left'] = this.warrantyLeft!.toJson();
    }
    return data;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['month'] = this.month;
    data['day'] = this.day;
    data['percentage'] = this.percentage;
    return data;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['image'] = this.image;
    return data;
  }
}
