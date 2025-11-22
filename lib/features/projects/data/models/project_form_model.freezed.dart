// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_form_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectForm {

 int get step; Project get project;
/// Create a copy of ProjectForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectFormCopyWith<ProjectForm> get copyWith => _$ProjectFormCopyWithImpl<ProjectForm>(this as ProjectForm, _$identity);

  /// Serializes this ProjectForm to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectForm&&(identical(other.step, step) || other.step == step)&&(identical(other.project, project) || other.project == project));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,project);

@override
String toString() {
  return 'ProjectForm(step: $step, project: $project)';
}


}

/// @nodoc
abstract mixin class $ProjectFormCopyWith<$Res>  {
  factory $ProjectFormCopyWith(ProjectForm value, $Res Function(ProjectForm) _then) = _$ProjectFormCopyWithImpl;
@useResult
$Res call({
 int step, Project project
});


$ProjectCopyWith<$Res> get project;

}
/// @nodoc
class _$ProjectFormCopyWithImpl<$Res>
    implements $ProjectFormCopyWith<$Res> {
  _$ProjectFormCopyWithImpl(this._self, this._then);

  final ProjectForm _self;
  final $Res Function(ProjectForm) _then;

/// Create a copy of ProjectForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? project = null,}) {
  return _then(_self.copyWith(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as Project,
  ));
}
/// Create a copy of ProjectForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectCopyWith<$Res> get project {
  
  return $ProjectCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProjectForm].
extension ProjectFormPatterns on ProjectForm {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectForm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectForm() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectForm value)  $default,){
final _that = this;
switch (_that) {
case _ProjectForm():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectForm value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectForm() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int step,  Project project)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectForm() when $default != null:
return $default(_that.step,_that.project);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int step,  Project project)  $default,) {final _that = this;
switch (_that) {
case _ProjectForm():
return $default(_that.step,_that.project);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int step,  Project project)?  $default,) {final _that = this;
switch (_that) {
case _ProjectForm() when $default != null:
return $default(_that.step,_that.project);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProjectForm implements ProjectForm {
   _ProjectForm({required this.step, required this.project});
  factory _ProjectForm.fromJson(Map<String, dynamic> json) => _$ProjectFormFromJson(json);

@override final  int step;
@override final  Project project;

/// Create a copy of ProjectForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectFormCopyWith<_ProjectForm> get copyWith => __$ProjectFormCopyWithImpl<_ProjectForm>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectFormToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectForm&&(identical(other.step, step) || other.step == step)&&(identical(other.project, project) || other.project == project));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,project);

@override
String toString() {
  return 'ProjectForm(step: $step, project: $project)';
}


}

/// @nodoc
abstract mixin class _$ProjectFormCopyWith<$Res> implements $ProjectFormCopyWith<$Res> {
  factory _$ProjectFormCopyWith(_ProjectForm value, $Res Function(_ProjectForm) _then) = __$ProjectFormCopyWithImpl;
@override @useResult
$Res call({
 int step, Project project
});


@override $ProjectCopyWith<$Res> get project;

}
/// @nodoc
class __$ProjectFormCopyWithImpl<$Res>
    implements _$ProjectFormCopyWith<$Res> {
  __$ProjectFormCopyWithImpl(this._self, this._then);

  final _ProjectForm _self;
  final $Res Function(_ProjectForm) _then;

/// Create a copy of ProjectForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? project = null,}) {
  return _then(_ProjectForm(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as Project,
  ));
}

/// Create a copy of ProjectForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectCopyWith<$Res> get project {
  
  return $ProjectCopyWith<$Res>(_self.project, (value) {
    return _then(_self.copyWith(project: value));
  });
}
}

// dart format on
