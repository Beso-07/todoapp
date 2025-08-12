// class NoteModel {
//   final int id;
//   final String title;
//   final DateTime createdAt;

//   NoteModel({
//     required this.id,
//     required this.title,
//     required this.createdAt,
//   });

//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'title': title,
//       'createdAt': createdAt.toIso8601String(),
//     };
//   }

//   NoteModel.fromMap(Map<String, dynamic> map)
//     : id = map['id'],
//       title = map['title'] ?? '',
//       createdAt = DateTime.parse(map['createdAt']);
// }
