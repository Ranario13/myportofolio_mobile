import 'package:json_annotation/json_annotation.dart';

part 'skill.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Skill {
  final String? id;
  final String title;
  final String description;
  final String category;

  const Skill({this.id, required this.title, required this.description, required this.category});

  factory Skill.fromJson(Map<String, dynamic> json) => _$SkillFromJson(json);
  Map<String, dynamic> toJson() => _$SkillToJson(this);
}
