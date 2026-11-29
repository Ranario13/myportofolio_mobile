import 'package:json_annotation/json_annotation.dart';

part 'skill.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Skill {
  final String? id;
  final String name;
  final String description;
  final String category;
  final int proficiencyLevel;

  const Skill({
    this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.proficiencyLevel,
  });

  factory Skill.fromJson(Map<String, dynamic> json) => _$SkillFromJson(json);
  Map<String, dynamic> toJson() => _$SkillToJson(this);
}
