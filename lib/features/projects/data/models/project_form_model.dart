import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jects/features/projects/data/models/model.dart';

part 'project_form_model.freezed.dart';
part 'project_form_model.g.dart';

@freezed
abstract class ProjectForm with _$ProjectForm {
  factory ProjectForm({
    required int step,
    required Project project,
  }) = _ProjectForm;

  factory ProjectForm.fromJson(Map<String, dynamic> json) =>
      _$ProjectFormFromJson(json);

}