import 'package:freezed_annotation/freezed_annotation.dart';

part 'model.freezed.dart';
part 'model.g.dart';

@freezed
abstract class Project with _$Project {
  factory Project({
    required String id,
    required String name,
    required String description,
    @JsonKey(name: 'hero_image') required String heroImage,
    required List<String> gallery,
    String? url,
    String? github,
    required List<String> technologies,
    required String team,
    required String role,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'end_date') DateTime? endDate,
    @Default(ProjectStatus.completed) ProjectStatus status,
    @Default(ProjectCategory.mobile) ProjectCategory category,
    @JsonKey(name: 'is_featured') @Default(false) bool isFeatured,
    @JsonKey(name: 'key_features') List<String>? keyFeatures,
    String? impact,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);

  factory Project.empty() => Project(
    id: '',
    name: '',
    description: '',
    heroImage: '',
    gallery: [],
    technologies: [],
    team: '',
    role: '',
    status: ProjectStatus.completed,
    category: ProjectCategory.mobile,
    isFeatured: false,
    keyFeatures: [],
    impact: '',
  );
}


enum ProjectStatus { completed, inProgress, archived }

enum ProjectCategory { mobile, web, crossPlatform, web3, other }
