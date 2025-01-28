class SingleUserDataModel {
  bool? success;
  Data? data;

  SingleUserDataModel({this.success, this.data});

  SingleUserDataModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  @override
  String toString() {
    return 'SingleUserDataModel(success: $success, data: $data)';
  }
}

class Data {
  User? user;
  List<Batteries>? batteries;
  List<Warranties>? warranties;

  Data({this.user, this.batteries, this.warranties});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    if (json['batteries'] != null) {
      batteries = <Batteries>[];
      json['batteries'].forEach((v) {
        batteries!.add(Batteries.fromJson(v));
      });
    }
    if (json['warranties'] != null) {
      warranties = <Warranties>[];
      json['warranties'].forEach((v) {
        warranties!.add(Warranties.fromJson(v));
      });
    }
  }

  @override
  String toString() {
    return 'Data(user: $user, batteries: $batteries, warranties: $warranties)';
  }
}

class User {
  var id;
  String? name;
  String? email;
  String? image;
  String? address;
  String? role;

  User({this.id, this.name, this.email, this.image, this.address, this.role});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    image = json['image'];
    address = json['address'];
    role = json['role'];
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, image: $image, address: $address, role: $role)';
  }
}

class Batteries {
  var id;
  String? name;
  String? serialNumber;
  String? status;
  String? image;
  String? purchaseDate;
  WarrantyLeft? warrantyLeft;

  Batteries(
      {this.id,
        this.name,
        this.serialNumber,
        this.status,
        this.image,
        this.purchaseDate,
        this.warrantyLeft});

  Batteries.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    serialNumber = json['serialNumber'];
    status = json['status'];
    image = json['image'];
    purchaseDate = json['purchaseDate'];
    warrantyLeft = json['warranty_left'] != null
        ? WarrantyLeft.fromJson(json['warranty_left'])
        : null;
  }

  @override
  String toString() {
    return 'Batteries(id: $id, name: $name, serialNumber: $serialNumber, status: $status, image: $image, purchaseDate: $purchaseDate, warrantyLeft: $warrantyLeft)';
  }
}

class WarrantyLeft {
  var month;
  var day;
  double? percentage;

  WarrantyLeft({this.month, this.day, this.percentage});

  WarrantyLeft.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    day = json['day'];

    // Convert `percentage` to double if it's an int
    if (json['percentage'] != null) {
      percentage = (json['percentage'] is int)
          ? (json['percentage'] as int).toDouble()
          : json['percentage'];
    }
  }

  @override
  String toString() {
    return 'WarrantyLeft(month: $month, day: $day, percentage: $percentage)';
  }
}

class Warranties {
  var id;
  String? serialNumber;
  String? status;
  String? image;
  String? requestDate;
  var batteryId;

  Warranties(
      {this.id,
        this.serialNumber,
        this.status,
        this.image,
        this.requestDate,
        this.batteryId});

  Warranties.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serialNumber = json['serialNumber'];
    status = json['status'];
    image = json['image'];
    requestDate = json['requestDate'];
    batteryId = json['batteryId'];
  }

  @override
  String toString() {
    return 'Warranties(id: $id, serialNumber: $serialNumber, status: $status, image: $image, requestDate: $requestDate, batteryId: $batteryId)';
  }
}
