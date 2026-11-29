// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'experience.dart';

Experience _$ExperienceFromJson(Map<String, dynamic> json) => Experience(
  id: json['id'] as String?,
  title: json['title'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
);

Map<String, dynamic> _$ExperienceToJson(Experience instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
};
