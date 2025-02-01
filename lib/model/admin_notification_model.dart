class AdminNotificationModel {
  bool? success;
  List<Notifications>? notifications;

  AdminNotificationModel({this.success, this.notifications});

  AdminNotificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.notifications != null) {
      data['notifications'] =
          this.notifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Notifications {
  int? id;
  String? title;
  String? message;
  String? image;
  String? eventId;
  String? eventType;
  Data? data;
  int? userId;
  bool? isRead;
  String? createdAt;
  User? user;
  WarrantyLeft? warrantyLeft;

  Notifications(
      {this.id,
        this.title,
        this.message,
        this.image,
        this.eventId,
        this.eventType,
        this.data,
        this.userId,
        this.isRead,
        this.createdAt,
        this.user,
        this.warrantyLeft});

  Notifications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    message = json['message'];
    image = json['image'];
    eventId = json['eventId'];
    eventType = json['eventType'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    userId = json['userId'];
    isRead = json['isRead'];
    createdAt = json['createdAt'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    warrantyLeft = json['warranty_left'] != null
        ? new WarrantyLeft.fromJson(json['warranty_left'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['message'] = this.message;
    data['image'] = this.image;
    data['eventId'] = this.eventId;
    data['eventType'] = this.eventType;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['userId'] = this.userId;
    data['isRead'] = this.isRead;
    data['createdAt'] = this.createdAt;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.warrantyLeft != null) {
      data['warranty_left'] = this.warrantyLeft!.toJson();
    }
    return data;
  }
}

class Data {
  String? status;
  String? userId;
  String? userName;
  String? userEmail;
  String? warrantyId;
  String? batteryName;
  String? purchaseDate;
  String? serialNumber;
  String? batteryId;

  Data(
      {this.status,
        this.userId,
        this.userName,
        this.userEmail,
        this.warrantyId,
        this.batteryName,
        this.purchaseDate,
        this.serialNumber,
        this.batteryId});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userId = json['userId'];
    userName = json['userName'];
    userEmail = json['userEmail'];
    warrantyId = json['warrantyId'];
    batteryName = json['batteryName'];
    purchaseDate = json['purchaseDate'];
    serialNumber = json['serialNumber'];
    batteryId = json['batteryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['userId'] = this.userId;
    data['userName'] = this.userName;
    data['userEmail'] = this.userEmail;
    data['warrantyId'] = this.warrantyId;
    data['batteryName'] = this.batteryName;
    data['purchaseDate'] = this.purchaseDate;
    data['serialNumber'] = this.serialNumber;
    data['batteryId'] = this.batteryId;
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

class WarrantyLeft {
  int? month;
  int? day;
  double? percentage;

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
