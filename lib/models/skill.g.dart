// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'skill.dart';

Skill _$SkillFromJson(Map<String, dynamic> json) => Skill(
  id: json['id'] as String?,
  title: json['title'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
);

Map<String, dynamic> _$SkillToJson(Skill instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
};
