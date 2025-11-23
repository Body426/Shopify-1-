class Regestraionmodel {
  bool status;
  String message;
  int userId;
  Regestraionmodel({required this.message, required this.status, required this.userId});
  factory Regestraionmodel.fromjson(Map<String, dynamic> jsonn) {
    return Regestraionmodel(
      message: jsonn["message"],
      status: jsonn["status"],
      userId: jsonn["userId"],
    );
  }
}
