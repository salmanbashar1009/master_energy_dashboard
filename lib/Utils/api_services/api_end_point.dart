class AppUrls {
  AppUrls._();
  static const String baseUrl = 'http://192.168.40.47:3000';
  static const String login = '$baseUrl/users/login';
  static const String allBattery = '$baseUrl/battery/my-batteries';
  static const String allwarrenty = '$baseUrl/warranty/get-all';
  static const String allUsers = '$baseUrl/users/stats';
  static const String dashboardData = '$baseUrl/users/stats';


  static  String registrationrequestAccept(id) => '$baseUrl/battery/registration/accept/${id}';




  static const String registerRequest = '$baseUrl/battery/get-pending';
  static const String warrantyRequest = '$baseUrl/warranty/get-pending';

  static  String singleUserData(id) => '$baseUrl/users/complete-profile/${id}';


  static const String adminNotification = '$baseUrl/notification/admin';
  static const String updateUserProfile = '$baseUrl/users/edit-profile';



}