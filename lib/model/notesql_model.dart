class NotesqlModel {
  final int? id;
  final String title;
  final String discription;
  NotesqlModel({this.id,required this.title, required this.discription});
  Map<String, dynamic> toMap() {
    return 
    {"id": id,
      
      
      "title": title, "discription": discription};
  }

  factory NotesqlModel.fromMap(Map<String, dynamic> map) {
    return NotesqlModel(id: map["id"],title: map["title"], discription: map["discription"]);
  }
}
