// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Project {

 String get id; String get name; String get description;@JsonKey(name: 'hero_image') String get heroImage; List<String> get gallery; String? get url; String? get github; List<String> get technologies; String get team; String get role;@JsonKey(name: 'start_date') DateTime? get startDate;@JsonKey(name: 'end_date') DateTime? get endDate; ProjectStatus get status; ProjectCategory get category;@JsonKey(name: 'is_featured') bool get isFeatured;@JsonKey(name: 'key_features') List<String>? get keyFeatures; String? get impact;
/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCopyWith<Project> get copyWith => _$ProjectCopyWithImpl<Project>(this as Project, _$identity);

  /// Serializes this Project to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Project&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.heroImage, heroImage) || other.heroImage == heroImage)&&const DeepCollectionEquality().equals(other.gallery, gallery)&&(identical(other.url, url) || other.url == url)&&(identical(other.github, github) || other.github == github)&&const DeepCollectionEquality().equals(other.technologies, technologies)&&(identical(other.team, team) || other.team == team)&&(identical(other.role, role) || other.role == role)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.category, category) || other.category == category)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&const DeepCollectionEquality().equals(other.keyFeatures, keyFeatures)&&(identical(other.impact, impact) || other.impact == impact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,heroImage,const DeepCollectionEquality().hash(gallery),url,github,const DeepCollectionEquality().hash(technologies),team,role,startDate,endDate,status,category,isFeatured,const DeepCollectionEquality().hash(keyFeatures),impact);

@override
String toString() {
  return 'Project(id: $id, name: $name, description: $description, heroImage: $heroImage, gallery: $gallery, url: $url, github: $github, technologies: $technologies, team: $team, role: $role, startDate: $startDate, endDate: $endDate, status: $status, category: $category, isFeatured: $isFeatured, keyFeatures: $keyFeatures, impact: $impact)';
}


}

/// @nodoc
abstract mixin class $ProjectCopyWith<$Res>  {
  factory $ProjectCopyWith(Project value, $Res Function(Project) _then) = _$ProjectCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(name: 'hero_image') String heroImage, List<String> gallery, String? url, String? github, List<String> technologies, String team, String role,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'end_date') DateTime? endDate, ProjectStatus status, ProjectCategory category,@JsonKey(name: 'is_featured') bool isFeatured,@JsonKey(name: 'key_features') List<String>? keyFeatures, String? impact
});




}
/// @nodoc
class _$ProjectCopyWithImpl<$Res>
    implements $ProjectCopyWith<$Res> {
  _$ProjectCopyWithImpl(this._self, this._then);

  final Project _self;
  final $Res Function(Project) _then;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? heroImage = null,Object? gallery = null,Object? url = freezed,Object? github = freezed,Object? technologies = null,Object? team = null,Object? role = null,Object? startDate = freezed,Object? endDate = freezed,Object? status = null,Object? category = null,Object? isFeatured = null,Object? keyFeatures = freezed,Object? impact = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,heroImage: null == heroImage ? _self.heroImage : heroImage // ignore: cast_nullable_to_non_nullable
as String,gallery: null == gallery ? _self.gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,technologies: null == technologies ? _self.technologies : technologies // ignore: cast_nullable_to_non_nullable
as List<String>,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProjectStatus,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ProjectCategory,isFeatured: null == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool,keyFeatures: freezed == keyFeatures ? _self.keyFeatures : keyFeatures // ignore: cast_nullable_to_non_nullable
as List<String>?,impact: freezed == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Project].
extension ProjectPatterns on Project {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Project value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Project value)  $default,){
final _that = this;
switch (_that) {
case _Project():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Project value)?  $default,){
final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(name: 'hero_image')  String heroImage,  List<String> gallery,  String? url,  String? github,  List<String> technologies,  String team,  String role, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate,  ProjectStatus status,  ProjectCategory category, @JsonKey(name: 'is_featured')  bool isFeatured, @JsonKey(name: 'key_features')  List<String>? keyFeatures,  String? impact)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.heroImage,_that.gallery,_that.url,_that.github,_that.technologies,_that.team,_that.role,_that.startDate,_that.endDate,_that.status,_that.category,_that.isFeatured,_that.keyFeatures,_that.impact);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(name: 'hero_image')  String heroImage,  List<String> gallery,  String? url,  String? github,  List<String> technologies,  String team,  String role, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate,  ProjectStatus status,  ProjectCategory category, @JsonKey(name: 'is_featured')  bool isFeatured, @JsonKey(name: 'key_features')  List<String>? keyFeatures,  String? impact)  $default,) {final _that = this;
switch (_that) {
case _Project():
return $default(_that.id,_that.name,_that.description,_that.heroImage,_that.gallery,_that.url,_that.github,_that.technologies,_that.team,_that.role,_that.startDate,_that.endDate,_that.status,_that.category,_that.isFeatured,_that.keyFeatures,_that.impact);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description, @JsonKey(name: 'hero_image')  String heroImage,  List<String> gallery,  String? url,  String? github,  List<String> technologies,  String team,  String role, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate,  ProjectStatus status,  ProjectCategory category, @JsonKey(name: 'is_featured')  bool isFeatured, @JsonKey(name: 'key_features')  List<String>? keyFeatures,  String? impact)?  $default,) {final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.heroImage,_that.gallery,_that.url,_that.github,_that.technologies,_that.team,_that.role,_that.startDate,_that.endDate,_that.status,_that.category,_that.isFeatured,_that.keyFeatures,_that.impact);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Project implements Project {
   _Project({required this.id, required this.name, required this.description, @JsonKey(name: 'hero_image') required this.heroImage, required final  List<String> gallery, this.url, this.github, required final  List<String> technologies, required this.team, required this.role, @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'end_date') this.endDate, this.status = ProjectStatus.completed, this.category = ProjectCategory.mobile, @JsonKey(name: 'is_featured') this.isFeatured = false, @JsonKey(name: 'key_features') final  List<String>? keyFeatures, this.impact}): _gallery = gallery,_technologies = technologies,_keyFeatures = keyFeatures;
  factory _Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override@JsonKey(name: 'hero_image') final  String heroImage;
 final  List<String> _gallery;
@override List<String> get gallery {
  if (_gallery is EqualUnmodifiableListView) return _gallery;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gallery);
}

@override final  String? url;
@override final  String? github;
 final  List<String> _technologies;
@override List<String> get technologies {
  if (_technologies is EqualUnmodifiableListView) return _technologies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_technologies);
}

@override final  String team;
@override final  String role;
@override@JsonKey(name: 'start_date') final  DateTime? startDate;
@override@JsonKey(name: 'end_date') final  DateTime? endDate;
@override@JsonKey() final  ProjectStatus status;
@override@JsonKey() final  ProjectCategory category;
@override@JsonKey(name: 'is_featured') final  bool isFeatured;
 final  List<String>? _keyFeatures;
@override@JsonKey(name: 'key_features') List<String>? get keyFeatures {
  final value = _keyFeatures;
  if (value == null) return null;
  if (_keyFeatures is EqualUnmodifiableListView) return _keyFeatures;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? impact;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectCopyWith<_Project> get copyWith => __$ProjectCopyWithImpl<_Project>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Project&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.heroImage, heroImage) || other.heroImage == heroImage)&&const DeepCollectionEquality().equals(other._gallery, _gallery)&&(identical(other.url, url) || other.url == url)&&(identical(other.github, github) || other.github == github)&&const DeepCollectionEquality().equals(other._technologies, _technologies)&&(identical(other.team, team) || other.team == team)&&(identical(other.role, role) || other.role == role)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.category, category) || other.category == category)&&(identical(other.isFeatured, isFeatured) || other.isFeatured == isFeatured)&&const DeepCollectionEquality().equals(other._keyFeatures, _keyFeatures)&&(identical(other.impact, impact) || other.impact == impact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,heroImage,const DeepCollectionEquality().hash(_gallery),url,github,const DeepCollectionEquality().hash(_technologies),team,role,startDate,endDate,status,category,isFeatured,const DeepCollectionEquality().hash(_keyFeatures),impact);

@override
String toString() {
  return 'Project(id: $id, name: $name, description: $description, heroImage: $heroImage, gallery: $gallery, url: $url, github: $github, technologies: $technologies, team: $team, role: $role, startDate: $startDate, endDate: $endDate, status: $status, category: $category, isFeatured: $isFeatured, keyFeatures: $keyFeatures, impact: $impact)';
}


}

/// @nodoc
abstract mixin class _$ProjectCopyWith<$Res> implements $ProjectCopyWith<$Res> {
  factory _$ProjectCopyWith(_Project value, $Res Function(_Project) _then) = __$ProjectCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(name: 'hero_image') String heroImage, List<String> gallery, String? url, String? github, List<String> technologies, String team, String role,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'end_date') DateTime? endDate, ProjectStatus status, ProjectCategory category,@JsonKey(name: 'is_featured') bool isFeatured,@JsonKey(name: 'key_features') List<String>? keyFeatures, String? impact
});




}
/// @nodoc
class __$ProjectCopyWithImpl<$Res>
    implements _$ProjectCopyWith<$Res> {
  __$ProjectCopyWithImpl(this._self, this._then);

  final _Project _self;
  final $Res Function(_Project) _then;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? heroImage = null,Object? gallery = null,Object? url = freezed,Object? github = freezed,Object? technologies = null,Object? team = null,Object? role = null,Object? startDate = freezed,Object? endDate = freezed,Object? status = null,Object? category = null,Object? isFeatured = null,Object? keyFeatures = freezed,Object? impact = freezed,}) {
  return _then(_Project(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,heroImage: null == heroImage ? _self.heroImage : heroImage // ignore: cast_nullable_to_non_nullable
as String,gallery: null == gallery ? _self._gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,technologies: null == technologies ? _self._technologies : technologies // ignore: cast_nullable_to_non_nullable
as List<String>,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProjectStatus,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ProjectCategory,isFeatured: null == isFeatured ? _self.isFeatured : isFeatured // ignore: cast_nullable_to_non_nullable
as bool,keyFeatures: freezed == keyFeatures ? _self._keyFeatures : keyFeatures // ignore: cast_nullable_to_non_nullable
as List<String>?,impact: freezed == impact ? _self.impact : impact // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
