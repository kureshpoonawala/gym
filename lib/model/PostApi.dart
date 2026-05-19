// To parse this JSON data, do
//
//     final postapi = postapiFromJson(jsonString);

import 'dart:convert';

List<Postapi> postapiFromJson(String str) => List<Postapi>.from(json.decode(str).map((x) => Postapi.fromJson(x)));

String postapiToJson(List<Postapi> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Postapi {
  int userId;
  int id;
  String title;
  String body;

  Postapi({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory Postapi.fromJson(Map<String, dynamic> json) => Postapi(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    body: json["body"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "body": body,
  };
}
