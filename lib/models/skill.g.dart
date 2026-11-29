// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'skill.dart';

Skill _$SkillFromJson(Map<String, dynamic> json) => Skill(
  id: json['id'] as String?,
  name: json['name'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  proficiencyLevel: json['proficiency_level'] as int,
);

Map<String, dynamic> _$SkillToJson(Skill instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'category': instance.category,
  'proficiency_level': instance.proficiencyLevel,
};
