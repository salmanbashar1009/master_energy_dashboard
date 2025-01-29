class AllUsersModel {
  bool? success;
  Statistics? statistics;
  List<Users>? users;
  List<Warranties>? warranties;

  AllUsersModel({this.success, this.statistics, this.users, this.warranties});

  AllUsersModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statistics = json['statistics'] != null
        ? new Statistics.fromJson(json['statistics'])
        : null;
    if (json['users'] != null) {
      users = <Users>[];
      json['users'].forEach((v) {
        users!.add(new Users.fromJson(v));
      });
    }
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
    if (this.statistics != null) {
      data['statistics'] = this.statistics!.toJson();
    }
    if (this.users != null) {
      data['users'] = this.users!.map((v) => v.toJson()).toList();
    }
    if (this.warranties != null) {
      data['warranties'] = this.warranties!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Statistics {
  int? activeUsers;
  int? totalBatteries;
  int? activeBatteries;
  int? totalWarranties;
  int? activeWarranties;
  int? expiredWarranties;

  Statistics(
      {this.activeUsers,
        this.totalBatteries,
        this.activeBatteries,
        this.totalWarranties,
        this.activeWarranties,
        this.expiredWarranties});

  Statistics.fromJson(Map<String, dynamic> json) {
    activeUsers = json['activeUsers'];
    totalBatteries = json['totalBatteries'];
    activeBatteries = json['activeBatteries'];
    totalWarranties = json['totalWarranties'];
    activeWarranties = json['activeWarranties'];
    expiredWarranties = json['expiredWarranties'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['activeUsers'] = this.activeUsers;
    data['totalBatteries'] = this.totalBatteries;
    data['activeBatteries'] = this.activeBatteries;
    data['totalWarranties'] = this.totalWarranties;
    data['activeWarranties'] = this.activeWarranties;
    data['expiredWarranties'] = this.expiredWarranties;
    return data;
  }
}

class Users {
  int? id;
  String? name;
  String? email;
  String? image;
  int? totalBatteries;
  int? activeBatteries;
  int? warranties;

  Users(
      {this.id,
        this.name,
        this.email,
        this.image,
        this.totalBatteries,
        this.activeBatteries,
        this.warranties});

  Users.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    image = json['image'];
    totalBatteries = json['totalBatteries'];
    activeBatteries = json['activeBatteries'];
    warranties = json['warranties'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['image'] = this.image;
    data['totalBatteries'] = this.totalBatteries;
    data['activeBatteries'] = this.activeBatteries;
    data['warranties'] = this.warranties;
    return data;
  }
}

class Warranties {
  int? id;
  String? serialNumber;
  String? batterySerialNumber;
  String? status;
  String? warrantyStatus;
  String? requestDate;
  String? image;
  User? user;

  Warranties(
      {this.id,
        this.serialNumber,
        this.batterySerialNumber,
        this.status,
        this.warrantyStatus,
        this.requestDate,
        this.image,
        this.user});

  Warranties.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serialNumber = json['serialNumber'];
    batterySerialNumber = json['batterySerialNumber'];
    status = json['status'];
    warrantyStatus = json['warrantyStatus'];
    requestDate = json['requestDate'];
    image = json['image'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['serialNumber'] = this.serialNumber;
    data['batterySerialNumber'] = this.batterySerialNumber;
    data['status'] = this.status;
    data['warrantyStatus'] = this.warrantyStatus;
    data['requestDate'] = this.requestDate;
    data['image'] = this.image;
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

  User({this.id, this.name, this.email});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    return data;
  }
}