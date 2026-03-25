class Student {

  final String name;
  final String roll;

  Student({
    required this.name,
    required this.roll
  });

  factory Student.fromJson(Map<String,dynamic> json){

    return Student(
      name: json["name"],
      roll: json["roll"]
    );
  }
}