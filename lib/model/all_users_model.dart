class AllUsersModel {
  bool? success;
  Statistics? statistics;
  List<Users>? users;

  AllUsersModel({this.success, this.statistics, this.users});

  AllUsersModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statistics = json['statistics'] != null
        ? Statistics.fromJson(json['statistics'])
        : null;
    if (json['users'] != null) {
      users = <Users>[];
      json['users'].forEach((v) {
        users!.add(Users.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = this.success;
    if (this.statistics != null) {
      data['statistics'] = this.statistics!.toJson();
    }
    if (this.users != null) {
      data['users'] = this.users!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  String toString() {
    return 'AllUsersModel(success: $success, statistics: $statistics, users: $users)';
  }
}

class Statistics {
  int? activeUsers;
  int? totalBatteries;
  int? activeBatteries;

  Statistics({this.activeUsers, this.totalBatteries, this.activeBatteries});

  Statistics.fromJson(Map<String, dynamic> json) {
    activeUsers = json['activeUsers'];
    totalBatteries = json['totalBatteries'];
    activeBatteries = json['activeBatteries'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['activeUsers'] = this.activeUsers;
    data['totalBatteries'] = this.totalBatteries;
    data['activeBatteries'] = this.activeBatteries;
    return data;
  }

  @override
  String toString() {
    return 'Statistics(activeUsers: $activeUsers, totalBatteries: $totalBatteries, activeBatteries: $activeBatteries)';
  }
}

class Users {
  int? id;
  String? name;
  String? email;
  String? image;
  int? totalBatteries;
  int? activeBatteries;

  Users(
      {this.id,
        this.name,
        this.email,
        this.image,
        this.totalBatteries,
        this.activeBatteries});

  Users.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    image = json['image'];
    totalBatteries = json['totalBatteries'];
    activeBatteries = json['activeBatteries'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['image'] = this.image;
    data['totalBatteries'] = this.totalBatteries;
    data['activeBatteries'] = this.activeBatteries;
    return data;
  }

  @override
  String toString() {
    return 'Users(id: $id, name: $name, email: $email, image: $image, totalBatteries: $totalBatteries, activeBatteries: $activeBatteries)';
  }
}
