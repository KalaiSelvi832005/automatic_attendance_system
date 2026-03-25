class Attendance {

  final String name;
  final String status;

  Attendance({
    required this.name,
    required this.status
  });

  factory Attendance.fromJson(Map<String,dynamic> json){

    return Attendance(
      name: json["name"],
      status: json["status"]
    );
  }
}