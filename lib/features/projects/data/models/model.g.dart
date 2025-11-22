// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Project _$ProjectFromJson(Map<String, dynamic> json) => _Project(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  heroImage: json['hero_image'] as String,
  gallery: (json['gallery'] as List<dynamic>).map((e) => e as String).toList(),
  url: json['url'] as String?,
  github: json['github'] as String?,
  technologies: (json['technologies'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  team: json['team'] as String,
  role: json['role'] as String,
  startDate: json['start_date'] == null
      ? null
      : DateTime.parse(json['start_date'] as String),
  endDate: json['end_date'] == null
      ? null
      : DateTime.parse(json['end_date'] as String),
  status:
      $enumDecodeNullable(_$ProjectStatusEnumMap, json['status']) ??
      ProjectStatus.completed,
  category:
      $enumDecodeNullable(_$ProjectCategoryEnumMap, json['category']) ??
      ProjectCategory.mobile,
  isFeatured: json['is_featured'] as bool? ?? false,
  keyFeatures: (json['key_features'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  impact: json['impact'] as String?,
);

Map<String, dynamic> _$ProjectToJson(_Project instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'hero_image': instance.heroImage,
  'gallery': instance.gallery,
  'url': instance.url,
  'github': instance.github,
  'technologies': instance.technologies,
  'team': instance.team,
  'role': instance.role,
  'start_date': instance.startDate?.toIso8601String(),
  'end_date': instance.endDate?.toIso8601String(),
  'status': _$ProjectStatusEnumMap[instance.status]!,
  'category': _$ProjectCategoryEnumMap[instance.category]!,
  'is_featured': instance.isFeatured,
  'key_features': instance.keyFeatures,
  'impact': instance.impact,
};

const _$ProjectStatusEnumMap = {
  ProjectStatus.completed: 'completed',
  ProjectStatus.inProgress: 'inProgress',
  ProjectStatus.archived: 'archived',
};

const _$ProjectCategoryEnumMap = {
  ProjectCategory.mobile: 'mobile',
  ProjectCategory.web: 'web',
  ProjectCategory.crossPlatform: 'crossPlatform',
  ProjectCategory.web3: 'web3',
  ProjectCategory.other: 'other',
};
