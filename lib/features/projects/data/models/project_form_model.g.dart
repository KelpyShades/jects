// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_form_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectForm _$ProjectFormFromJson(Map<String, dynamic> json) => _ProjectForm(
  step: (json['step'] as num).toInt(),
  project: Project.fromJson(json['project'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProjectFormToJson(_ProjectForm instance) =>
    <String, dynamic>{'step': instance.step, 'project': instance.project};
