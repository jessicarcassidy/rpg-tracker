// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'value_objects.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Demographics {

 int? get age; String? get gender; String? get height; String? get weight;
/// Create a copy of Demographics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemographicsCopyWith<Demographics> get copyWith => _$DemographicsCopyWithImpl<Demographics>(this as Demographics, _$identity);

  /// Serializes this Demographics to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Demographics&&(identical(other.age, age) || other.age == age)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,age,gender,height,weight);

@override
String toString() {
  return 'Demographics(age: $age, gender: $gender, height: $height, weight: $weight)';
}


}

/// @nodoc
abstract mixin class $DemographicsCopyWith<$Res>  {
  factory $DemographicsCopyWith(Demographics value, $Res Function(Demographics) _then) = _$DemographicsCopyWithImpl;
@useResult
$Res call({
 int? age, String? gender, String? height, String? weight
});




}
/// @nodoc
class _$DemographicsCopyWithImpl<$Res>
    implements $DemographicsCopyWith<$Res> {
  _$DemographicsCopyWithImpl(this._self, this._then);

  final Demographics _self;
  final $Res Function(Demographics) _then;

/// Create a copy of Demographics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? age = freezed,Object? gender = freezed,Object? height = freezed,Object? weight = freezed,}) {
  return _then(_self.copyWith(
age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as String?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Demographics].
extension DemographicsPatterns on Demographics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Demographics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Demographics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Demographics value)  $default,){
final _that = this;
switch (_that) {
case _Demographics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Demographics value)?  $default,){
final _that = this;
switch (_that) {
case _Demographics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? age,  String? gender,  String? height,  String? weight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Demographics() when $default != null:
return $default(_that.age,_that.gender,_that.height,_that.weight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? age,  String? gender,  String? height,  String? weight)  $default,) {final _that = this;
switch (_that) {
case _Demographics():
return $default(_that.age,_that.gender,_that.height,_that.weight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? age,  String? gender,  String? height,  String? weight)?  $default,) {final _that = this;
switch (_that) {
case _Demographics() when $default != null:
return $default(_that.age,_that.gender,_that.height,_that.weight);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Demographics implements Demographics {
  const _Demographics({this.age, this.gender, this.height, this.weight});
  factory _Demographics.fromJson(Map<String, dynamic> json) => _$DemographicsFromJson(json);

@override final  int? age;
@override final  String? gender;
@override final  String? height;
@override final  String? weight;

/// Create a copy of Demographics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemographicsCopyWith<_Demographics> get copyWith => __$DemographicsCopyWithImpl<_Demographics>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DemographicsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Demographics&&(identical(other.age, age) || other.age == age)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.height, height) || other.height == height)&&(identical(other.weight, weight) || other.weight == weight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,age,gender,height,weight);

@override
String toString() {
  return 'Demographics(age: $age, gender: $gender, height: $height, weight: $weight)';
}


}

/// @nodoc
abstract mixin class _$DemographicsCopyWith<$Res> implements $DemographicsCopyWith<$Res> {
  factory _$DemographicsCopyWith(_Demographics value, $Res Function(_Demographics) _then) = __$DemographicsCopyWithImpl;
@override @useResult
$Res call({
 int? age, String? gender, String? height, String? weight
});




}
/// @nodoc
class __$DemographicsCopyWithImpl<$Res>
    implements _$DemographicsCopyWith<$Res> {
  __$DemographicsCopyWithImpl(this._self, this._then);

  final _Demographics _self;
  final $Res Function(_Demographics) _then;

/// Create a copy of Demographics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? age = freezed,Object? gender = freezed,Object? height = freezed,Object? weight = freezed,}) {
  return _then(_Demographics(
age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as String?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BookRef {

 String get bookId; String? get chapter;
/// Create a copy of BookRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookRefCopyWith<BookRef> get copyWith => _$BookRefCopyWithImpl<BookRef>(this as BookRef, _$identity);

  /// Serializes this BookRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookRef&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookId,chapter);

@override
String toString() {
  return 'BookRef(bookId: $bookId, chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class $BookRefCopyWith<$Res>  {
  factory $BookRefCopyWith(BookRef value, $Res Function(BookRef) _then) = _$BookRefCopyWithImpl;
@useResult
$Res call({
 String bookId, String? chapter
});




}
/// @nodoc
class _$BookRefCopyWithImpl<$Res>
    implements $BookRefCopyWith<$Res> {
  _$BookRefCopyWithImpl(this._self, this._then);

  final BookRef _self;
  final $Res Function(BookRef) _then;

/// Create a copy of BookRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookId = null,Object? chapter = freezed,}) {
  return _then(_self.copyWith(
bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookRef].
extension BookRefPatterns on BookRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookRef value)  $default,){
final _that = this;
switch (_that) {
case _BookRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookRef value)?  $default,){
final _that = this;
switch (_that) {
case _BookRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bookId,  String? chapter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookRef() when $default != null:
return $default(_that.bookId,_that.chapter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bookId,  String? chapter)  $default,) {final _that = this;
switch (_that) {
case _BookRef():
return $default(_that.bookId,_that.chapter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bookId,  String? chapter)?  $default,) {final _that = this;
switch (_that) {
case _BookRef() when $default != null:
return $default(_that.bookId,_that.chapter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookRef implements BookRef {
  const _BookRef({required this.bookId, this.chapter});
  factory _BookRef.fromJson(Map<String, dynamic> json) => _$BookRefFromJson(json);

@override final  String bookId;
@override final  String? chapter;

/// Create a copy of BookRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookRefCopyWith<_BookRef> get copyWith => __$BookRefCopyWithImpl<_BookRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookRef&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bookId,chapter);

@override
String toString() {
  return 'BookRef(bookId: $bookId, chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class _$BookRefCopyWith<$Res> implements $BookRefCopyWith<$Res> {
  factory _$BookRefCopyWith(_BookRef value, $Res Function(_BookRef) _then) = __$BookRefCopyWithImpl;
@override @useResult
$Res call({
 String bookId, String? chapter
});




}
/// @nodoc
class __$BookRefCopyWithImpl<$Res>
    implements _$BookRefCopyWith<$Res> {
  __$BookRefCopyWithImpl(this._self, this._then);

  final _BookRef _self;
  final $Res Function(_BookRef) _then;

/// Create a copy of BookRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookId = null,Object? chapter = freezed,}) {
  return _then(_BookRef(
bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WritingStyle {

 String get font; double get size;
/// Create a copy of WritingStyle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WritingStyleCopyWith<WritingStyle> get copyWith => _$WritingStyleCopyWithImpl<WritingStyle>(this as WritingStyle, _$identity);

  /// Serializes this WritingStyle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WritingStyle&&(identical(other.font, font) || other.font == font)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,font,size);

@override
String toString() {
  return 'WritingStyle(font: $font, size: $size)';
}


}

/// @nodoc
abstract mixin class $WritingStyleCopyWith<$Res>  {
  factory $WritingStyleCopyWith(WritingStyle value, $Res Function(WritingStyle) _then) = _$WritingStyleCopyWithImpl;
@useResult
$Res call({
 String font, double size
});




}
/// @nodoc
class _$WritingStyleCopyWithImpl<$Res>
    implements $WritingStyleCopyWith<$Res> {
  _$WritingStyleCopyWithImpl(this._self, this._then);

  final WritingStyle _self;
  final $Res Function(WritingStyle) _then;

/// Create a copy of WritingStyle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? font = null,Object? size = null,}) {
  return _then(_self.copyWith(
font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WritingStyle].
extension WritingStylePatterns on WritingStyle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WritingStyle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WritingStyle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WritingStyle value)  $default,){
final _that = this;
switch (_that) {
case _WritingStyle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WritingStyle value)?  $default,){
final _that = this;
switch (_that) {
case _WritingStyle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String font,  double size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WritingStyle() when $default != null:
return $default(_that.font,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String font,  double size)  $default,) {final _that = this;
switch (_that) {
case _WritingStyle():
return $default(_that.font,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String font,  double size)?  $default,) {final _that = this;
switch (_that) {
case _WritingStyle() when $default != null:
return $default(_that.font,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WritingStyle implements WritingStyle {
  const _WritingStyle({required this.font, required this.size});
  factory _WritingStyle.fromJson(Map<String, dynamic> json) => _$WritingStyleFromJson(json);

@override final  String font;
@override final  double size;

/// Create a copy of WritingStyle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WritingStyleCopyWith<_WritingStyle> get copyWith => __$WritingStyleCopyWithImpl<_WritingStyle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WritingStyleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WritingStyle&&(identical(other.font, font) || other.font == font)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,font,size);

@override
String toString() {
  return 'WritingStyle(font: $font, size: $size)';
}


}

/// @nodoc
abstract mixin class _$WritingStyleCopyWith<$Res> implements $WritingStyleCopyWith<$Res> {
  factory _$WritingStyleCopyWith(_WritingStyle value, $Res Function(_WritingStyle) _then) = __$WritingStyleCopyWithImpl;
@override @useResult
$Res call({
 String font, double size
});




}
/// @nodoc
class __$WritingStyleCopyWithImpl<$Res>
    implements _$WritingStyleCopyWith<$Res> {
  __$WritingStyleCopyWithImpl(this._self, this._then);

  final _WritingStyle _self;
  final $Res Function(_WritingStyle) _then;

/// Create a copy of WritingStyle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? font = null,Object? size = null,}) {
  return _then(_WritingStyle(
font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$LootEntry {

 String get itemRef; String? get note; double? get dropChance;
/// Create a copy of LootEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LootEntryCopyWith<LootEntry> get copyWith => _$LootEntryCopyWithImpl<LootEntry>(this as LootEntry, _$identity);

  /// Serializes this LootEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LootEntry&&(identical(other.itemRef, itemRef) || other.itemRef == itemRef)&&(identical(other.note, note) || other.note == note)&&(identical(other.dropChance, dropChance) || other.dropChance == dropChance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemRef,note,dropChance);

@override
String toString() {
  return 'LootEntry(itemRef: $itemRef, note: $note, dropChance: $dropChance)';
}


}

/// @nodoc
abstract mixin class $LootEntryCopyWith<$Res>  {
  factory $LootEntryCopyWith(LootEntry value, $Res Function(LootEntry) _then) = _$LootEntryCopyWithImpl;
@useResult
$Res call({
 String itemRef, String? note, double? dropChance
});




}
/// @nodoc
class _$LootEntryCopyWithImpl<$Res>
    implements $LootEntryCopyWith<$Res> {
  _$LootEntryCopyWithImpl(this._self, this._then);

  final LootEntry _self;
  final $Res Function(LootEntry) _then;

/// Create a copy of LootEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemRef = null,Object? note = freezed,Object? dropChance = freezed,}) {
  return _then(_self.copyWith(
itemRef: null == itemRef ? _self.itemRef : itemRef // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,dropChance: freezed == dropChance ? _self.dropChance : dropChance // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [LootEntry].
extension LootEntryPatterns on LootEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LootEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LootEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LootEntry value)  $default,){
final _that = this;
switch (_that) {
case _LootEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LootEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LootEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemRef,  String? note,  double? dropChance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LootEntry() when $default != null:
return $default(_that.itemRef,_that.note,_that.dropChance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemRef,  String? note,  double? dropChance)  $default,) {final _that = this;
switch (_that) {
case _LootEntry():
return $default(_that.itemRef,_that.note,_that.dropChance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemRef,  String? note,  double? dropChance)?  $default,) {final _that = this;
switch (_that) {
case _LootEntry() when $default != null:
return $default(_that.itemRef,_that.note,_that.dropChance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LootEntry implements LootEntry {
  const _LootEntry({required this.itemRef, this.note, this.dropChance});
  factory _LootEntry.fromJson(Map<String, dynamic> json) => _$LootEntryFromJson(json);

@override final  String itemRef;
@override final  String? note;
@override final  double? dropChance;

/// Create a copy of LootEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LootEntryCopyWith<_LootEntry> get copyWith => __$LootEntryCopyWithImpl<_LootEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LootEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LootEntry&&(identical(other.itemRef, itemRef) || other.itemRef == itemRef)&&(identical(other.note, note) || other.note == note)&&(identical(other.dropChance, dropChance) || other.dropChance == dropChance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemRef,note,dropChance);

@override
String toString() {
  return 'LootEntry(itemRef: $itemRef, note: $note, dropChance: $dropChance)';
}


}

/// @nodoc
abstract mixin class _$LootEntryCopyWith<$Res> implements $LootEntryCopyWith<$Res> {
  factory _$LootEntryCopyWith(_LootEntry value, $Res Function(_LootEntry) _then) = __$LootEntryCopyWithImpl;
@override @useResult
$Res call({
 String itemRef, String? note, double? dropChance
});




}
/// @nodoc
class __$LootEntryCopyWithImpl<$Res>
    implements _$LootEntryCopyWith<$Res> {
  __$LootEntryCopyWithImpl(this._self, this._then);

  final _LootEntry _self;
  final $Res Function(_LootEntry) _then;

/// Create a copy of LootEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemRef = null,Object? note = freezed,Object? dropChance = freezed,}) {
  return _then(_LootEntry(
itemRef: null == itemRef ? _self.itemRef : itemRef // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,dropChance: freezed == dropChance ? _self.dropChance : dropChance // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$HomeHistoryEntry {

 String get locationId; String? get note; bool get current; int? get tier; int? get level; String? get bookId; String? get chapter;
/// Create a copy of HomeHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeHistoryEntryCopyWith<HomeHistoryEntry> get copyWith => _$HomeHistoryEntryCopyWithImpl<HomeHistoryEntry>(this as HomeHistoryEntry, _$identity);

  /// Serializes this HomeHistoryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeHistoryEntry&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.note, note) || other.note == note)&&(identical(other.current, current) || other.current == current)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.level, level) || other.level == level)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationId,note,current,tier,level,bookId,chapter);

@override
String toString() {
  return 'HomeHistoryEntry(locationId: $locationId, note: $note, current: $current, tier: $tier, level: $level, bookId: $bookId, chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class $HomeHistoryEntryCopyWith<$Res>  {
  factory $HomeHistoryEntryCopyWith(HomeHistoryEntry value, $Res Function(HomeHistoryEntry) _then) = _$HomeHistoryEntryCopyWithImpl;
@useResult
$Res call({
 String locationId, String? note, bool current, int? tier, int? level, String? bookId, String? chapter
});




}
/// @nodoc
class _$HomeHistoryEntryCopyWithImpl<$Res>
    implements $HomeHistoryEntryCopyWith<$Res> {
  _$HomeHistoryEntryCopyWithImpl(this._self, this._then);

  final HomeHistoryEntry _self;
  final $Res Function(HomeHistoryEntry) _then;

/// Create a copy of HomeHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locationId = null,Object? note = freezed,Object? current = null,Object? tier = freezed,Object? level = freezed,Object? bookId = freezed,Object? chapter = freezed,}) {
  return _then(_self.copyWith(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int?,bookId: freezed == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeHistoryEntry].
extension HomeHistoryEntryPatterns on HomeHistoryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeHistoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeHistoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _HomeHistoryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeHistoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _HomeHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String locationId,  String? note,  bool current,  int? tier,  int? level,  String? bookId,  String? chapter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeHistoryEntry() when $default != null:
return $default(_that.locationId,_that.note,_that.current,_that.tier,_that.level,_that.bookId,_that.chapter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String locationId,  String? note,  bool current,  int? tier,  int? level,  String? bookId,  String? chapter)  $default,) {final _that = this;
switch (_that) {
case _HomeHistoryEntry():
return $default(_that.locationId,_that.note,_that.current,_that.tier,_that.level,_that.bookId,_that.chapter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String locationId,  String? note,  bool current,  int? tier,  int? level,  String? bookId,  String? chapter)?  $default,) {final _that = this;
switch (_that) {
case _HomeHistoryEntry() when $default != null:
return $default(_that.locationId,_that.note,_that.current,_that.tier,_that.level,_that.bookId,_that.chapter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeHistoryEntry implements HomeHistoryEntry {
  const _HomeHistoryEntry({required this.locationId, this.note, this.current = false, this.tier, this.level, this.bookId, this.chapter});
  factory _HomeHistoryEntry.fromJson(Map<String, dynamic> json) => _$HomeHistoryEntryFromJson(json);

@override final  String locationId;
@override final  String? note;
@override@JsonKey() final  bool current;
@override final  int? tier;
@override final  int? level;
@override final  String? bookId;
@override final  String? chapter;

/// Create a copy of HomeHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeHistoryEntryCopyWith<_HomeHistoryEntry> get copyWith => __$HomeHistoryEntryCopyWithImpl<_HomeHistoryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeHistoryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeHistoryEntry&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.note, note) || other.note == note)&&(identical(other.current, current) || other.current == current)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.level, level) || other.level == level)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationId,note,current,tier,level,bookId,chapter);

@override
String toString() {
  return 'HomeHistoryEntry(locationId: $locationId, note: $note, current: $current, tier: $tier, level: $level, bookId: $bookId, chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class _$HomeHistoryEntryCopyWith<$Res> implements $HomeHistoryEntryCopyWith<$Res> {
  factory _$HomeHistoryEntryCopyWith(_HomeHistoryEntry value, $Res Function(_HomeHistoryEntry) _then) = __$HomeHistoryEntryCopyWithImpl;
@override @useResult
$Res call({
 String locationId, String? note, bool current, int? tier, int? level, String? bookId, String? chapter
});




}
/// @nodoc
class __$HomeHistoryEntryCopyWithImpl<$Res>
    implements _$HomeHistoryEntryCopyWith<$Res> {
  __$HomeHistoryEntryCopyWithImpl(this._self, this._then);

  final _HomeHistoryEntry _self;
  final $Res Function(_HomeHistoryEntry) _then;

/// Create a copy of HomeHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locationId = null,Object? note = freezed,Object? current = null,Object? tier = freezed,Object? level = freezed,Object? bookId = freezed,Object? chapter = freezed,}) {
  return _then(_HomeHistoryEntry(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int?,bookId: freezed == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlaceEvent {

 String get locationId; PlaceKind get kind; String? get bookId; String? get chapter; String? get note; int get seq;
/// Create a copy of PlaceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceEventCopyWith<PlaceEvent> get copyWith => _$PlaceEventCopyWithImpl<PlaceEvent>(this as PlaceEvent, _$identity);

  /// Serializes this PlaceEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceEvent&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.note, note) || other.note == note)&&(identical(other.seq, seq) || other.seq == seq));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationId,kind,bookId,chapter,note,seq);

@override
String toString() {
  return 'PlaceEvent(locationId: $locationId, kind: $kind, bookId: $bookId, chapter: $chapter, note: $note, seq: $seq)';
}


}

/// @nodoc
abstract mixin class $PlaceEventCopyWith<$Res>  {
  factory $PlaceEventCopyWith(PlaceEvent value, $Res Function(PlaceEvent) _then) = _$PlaceEventCopyWithImpl;
@useResult
$Res call({
 String locationId, PlaceKind kind, String? bookId, String? chapter, String? note, int seq
});




}
/// @nodoc
class _$PlaceEventCopyWithImpl<$Res>
    implements $PlaceEventCopyWith<$Res> {
  _$PlaceEventCopyWithImpl(this._self, this._then);

  final PlaceEvent _self;
  final $Res Function(PlaceEvent) _then;

/// Create a copy of PlaceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locationId = null,Object? kind = null,Object? bookId = freezed,Object? chapter = freezed,Object? note = freezed,Object? seq = null,}) {
  return _then(_self.copyWith(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PlaceKind,bookId: freezed == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceEvent].
extension PlaceEventPatterns on PlaceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceEvent value)  $default,){
final _that = this;
switch (_that) {
case _PlaceEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String locationId,  PlaceKind kind,  String? bookId,  String? chapter,  String? note,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceEvent() when $default != null:
return $default(_that.locationId,_that.kind,_that.bookId,_that.chapter,_that.note,_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String locationId,  PlaceKind kind,  String? bookId,  String? chapter,  String? note,  int seq)  $default,) {final _that = this;
switch (_that) {
case _PlaceEvent():
return $default(_that.locationId,_that.kind,_that.bookId,_that.chapter,_that.note,_that.seq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String locationId,  PlaceKind kind,  String? bookId,  String? chapter,  String? note,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _PlaceEvent() when $default != null:
return $default(_that.locationId,_that.kind,_that.bookId,_that.chapter,_that.note,_that.seq);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaceEvent implements PlaceEvent {
  const _PlaceEvent({required this.locationId, required this.kind, this.bookId, this.chapter, this.note, required this.seq});
  factory _PlaceEvent.fromJson(Map<String, dynamic> json) => _$PlaceEventFromJson(json);

@override final  String locationId;
@override final  PlaceKind kind;
@override final  String? bookId;
@override final  String? chapter;
@override final  String? note;
@override final  int seq;

/// Create a copy of PlaceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceEventCopyWith<_PlaceEvent> get copyWith => __$PlaceEventCopyWithImpl<_PlaceEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceEventToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceEvent&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.note, note) || other.note == note)&&(identical(other.seq, seq) || other.seq == seq));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationId,kind,bookId,chapter,note,seq);

@override
String toString() {
  return 'PlaceEvent(locationId: $locationId, kind: $kind, bookId: $bookId, chapter: $chapter, note: $note, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$PlaceEventCopyWith<$Res> implements $PlaceEventCopyWith<$Res> {
  factory _$PlaceEventCopyWith(_PlaceEvent value, $Res Function(_PlaceEvent) _then) = __$PlaceEventCopyWithImpl;
@override @useResult
$Res call({
 String locationId, PlaceKind kind, String? bookId, String? chapter, String? note, int seq
});




}
/// @nodoc
class __$PlaceEventCopyWithImpl<$Res>
    implements _$PlaceEventCopyWith<$Res> {
  __$PlaceEventCopyWithImpl(this._self, this._then);

  final _PlaceEvent _self;
  final $Res Function(_PlaceEvent) _then;

/// Create a copy of PlaceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locationId = null,Object? kind = null,Object? bookId = freezed,Object? chapter = freezed,Object? note = freezed,Object? seq = null,}) {
  return _then(_PlaceEvent(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PlaceKind,bookId: freezed == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RouteStop {

 String get locationId; String? get note; bool get current; String? get bookId; String? get chapter;
/// Create a copy of RouteStop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RouteStopCopyWith<RouteStop> get copyWith => _$RouteStopCopyWithImpl<RouteStop>(this as RouteStop, _$identity);

  /// Serializes this RouteStop to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RouteStop&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.note, note) || other.note == note)&&(identical(other.current, current) || other.current == current)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationId,note,current,bookId,chapter);

@override
String toString() {
  return 'RouteStop(locationId: $locationId, note: $note, current: $current, bookId: $bookId, chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class $RouteStopCopyWith<$Res>  {
  factory $RouteStopCopyWith(RouteStop value, $Res Function(RouteStop) _then) = _$RouteStopCopyWithImpl;
@useResult
$Res call({
 String locationId, String? note, bool current, String? bookId, String? chapter
});




}
/// @nodoc
class _$RouteStopCopyWithImpl<$Res>
    implements $RouteStopCopyWith<$Res> {
  _$RouteStopCopyWithImpl(this._self, this._then);

  final RouteStop _self;
  final $Res Function(RouteStop) _then;

/// Create a copy of RouteStop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locationId = null,Object? note = freezed,Object? current = null,Object? bookId = freezed,Object? chapter = freezed,}) {
  return _then(_self.copyWith(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,bookId: freezed == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RouteStop].
extension RouteStopPatterns on RouteStop {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RouteStop value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RouteStop() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RouteStop value)  $default,){
final _that = this;
switch (_that) {
case _RouteStop():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RouteStop value)?  $default,){
final _that = this;
switch (_that) {
case _RouteStop() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String locationId,  String? note,  bool current,  String? bookId,  String? chapter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RouteStop() when $default != null:
return $default(_that.locationId,_that.note,_that.current,_that.bookId,_that.chapter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String locationId,  String? note,  bool current,  String? bookId,  String? chapter)  $default,) {final _that = this;
switch (_that) {
case _RouteStop():
return $default(_that.locationId,_that.note,_that.current,_that.bookId,_that.chapter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String locationId,  String? note,  bool current,  String? bookId,  String? chapter)?  $default,) {final _that = this;
switch (_that) {
case _RouteStop() when $default != null:
return $default(_that.locationId,_that.note,_that.current,_that.bookId,_that.chapter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RouteStop implements RouteStop {
  const _RouteStop({required this.locationId, this.note, this.current = false, this.bookId, this.chapter});
  factory _RouteStop.fromJson(Map<String, dynamic> json) => _$RouteStopFromJson(json);

@override final  String locationId;
@override final  String? note;
@override@JsonKey() final  bool current;
@override final  String? bookId;
@override final  String? chapter;

/// Create a copy of RouteStop
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RouteStopCopyWith<_RouteStop> get copyWith => __$RouteStopCopyWithImpl<_RouteStop>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RouteStopToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RouteStop&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.note, note) || other.note == note)&&(identical(other.current, current) || other.current == current)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationId,note,current,bookId,chapter);

@override
String toString() {
  return 'RouteStop(locationId: $locationId, note: $note, current: $current, bookId: $bookId, chapter: $chapter)';
}


}

/// @nodoc
abstract mixin class _$RouteStopCopyWith<$Res> implements $RouteStopCopyWith<$Res> {
  factory _$RouteStopCopyWith(_RouteStop value, $Res Function(_RouteStop) _then) = __$RouteStopCopyWithImpl;
@override @useResult
$Res call({
 String locationId, String? note, bool current, String? bookId, String? chapter
});




}
/// @nodoc
class __$RouteStopCopyWithImpl<$Res>
    implements _$RouteStopCopyWith<$Res> {
  __$RouteStopCopyWithImpl(this._self, this._then);

  final _RouteStop _self;
  final $Res Function(_RouteStop) _then;

/// Create a copy of RouteStop
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locationId = null,Object? note = freezed,Object? current = null,Object? bookId = freezed,Object? chapter = freezed,}) {
  return _then(_RouteStop(
locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,bookId: freezed == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as String?,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AssignedAbility {

 String get abilityId; int get level; AbilityCost? get costOverride;
/// Create a copy of AssignedAbility
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssignedAbilityCopyWith<AssignedAbility> get copyWith => _$AssignedAbilityCopyWithImpl<AssignedAbility>(this as AssignedAbility, _$identity);

  /// Serializes this AssignedAbility to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssignedAbility&&(identical(other.abilityId, abilityId) || other.abilityId == abilityId)&&(identical(other.level, level) || other.level == level)&&(identical(other.costOverride, costOverride) || other.costOverride == costOverride));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,abilityId,level,costOverride);

@override
String toString() {
  return 'AssignedAbility(abilityId: $abilityId, level: $level, costOverride: $costOverride)';
}


}

/// @nodoc
abstract mixin class $AssignedAbilityCopyWith<$Res>  {
  factory $AssignedAbilityCopyWith(AssignedAbility value, $Res Function(AssignedAbility) _then) = _$AssignedAbilityCopyWithImpl;
@useResult
$Res call({
 String abilityId, int level, AbilityCost? costOverride
});


$AbilityCostCopyWith<$Res>? get costOverride;

}
/// @nodoc
class _$AssignedAbilityCopyWithImpl<$Res>
    implements $AssignedAbilityCopyWith<$Res> {
  _$AssignedAbilityCopyWithImpl(this._self, this._then);

  final AssignedAbility _self;
  final $Res Function(AssignedAbility) _then;

/// Create a copy of AssignedAbility
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? abilityId = null,Object? level = null,Object? costOverride = freezed,}) {
  return _then(_self.copyWith(
abilityId: null == abilityId ? _self.abilityId : abilityId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,costOverride: freezed == costOverride ? _self.costOverride : costOverride // ignore: cast_nullable_to_non_nullable
as AbilityCost?,
  ));
}
/// Create a copy of AssignedAbility
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbilityCostCopyWith<$Res>? get costOverride {
    if (_self.costOverride == null) {
    return null;
  }

  return $AbilityCostCopyWith<$Res>(_self.costOverride!, (value) {
    return _then(_self.copyWith(costOverride: value));
  });
}
}


/// Adds pattern-matching-related methods to [AssignedAbility].
extension AssignedAbilityPatterns on AssignedAbility {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssignedAbility value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssignedAbility() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssignedAbility value)  $default,){
final _that = this;
switch (_that) {
case _AssignedAbility():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssignedAbility value)?  $default,){
final _that = this;
switch (_that) {
case _AssignedAbility() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String abilityId,  int level,  AbilityCost? costOverride)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssignedAbility() when $default != null:
return $default(_that.abilityId,_that.level,_that.costOverride);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String abilityId,  int level,  AbilityCost? costOverride)  $default,) {final _that = this;
switch (_that) {
case _AssignedAbility():
return $default(_that.abilityId,_that.level,_that.costOverride);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String abilityId,  int level,  AbilityCost? costOverride)?  $default,) {final _that = this;
switch (_that) {
case _AssignedAbility() when $default != null:
return $default(_that.abilityId,_that.level,_that.costOverride);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssignedAbility implements AssignedAbility {
  const _AssignedAbility({required this.abilityId, this.level = 1, this.costOverride});
  factory _AssignedAbility.fromJson(Map<String, dynamic> json) => _$AssignedAbilityFromJson(json);

@override final  String abilityId;
@override@JsonKey() final  int level;
@override final  AbilityCost? costOverride;

/// Create a copy of AssignedAbility
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssignedAbilityCopyWith<_AssignedAbility> get copyWith => __$AssignedAbilityCopyWithImpl<_AssignedAbility>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssignedAbilityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssignedAbility&&(identical(other.abilityId, abilityId) || other.abilityId == abilityId)&&(identical(other.level, level) || other.level == level)&&(identical(other.costOverride, costOverride) || other.costOverride == costOverride));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,abilityId,level,costOverride);

@override
String toString() {
  return 'AssignedAbility(abilityId: $abilityId, level: $level, costOverride: $costOverride)';
}


}

/// @nodoc
abstract mixin class _$AssignedAbilityCopyWith<$Res> implements $AssignedAbilityCopyWith<$Res> {
  factory _$AssignedAbilityCopyWith(_AssignedAbility value, $Res Function(_AssignedAbility) _then) = __$AssignedAbilityCopyWithImpl;
@override @useResult
$Res call({
 String abilityId, int level, AbilityCost? costOverride
});


@override $AbilityCostCopyWith<$Res>? get costOverride;

}
/// @nodoc
class __$AssignedAbilityCopyWithImpl<$Res>
    implements _$AssignedAbilityCopyWith<$Res> {
  __$AssignedAbilityCopyWithImpl(this._self, this._then);

  final _AssignedAbility _self;
  final $Res Function(_AssignedAbility) _then;

/// Create a copy of AssignedAbility
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? abilityId = null,Object? level = null,Object? costOverride = freezed,}) {
  return _then(_AssignedAbility(
abilityId: null == abilityId ? _self.abilityId : abilityId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,costOverride: freezed == costOverride ? _self.costOverride : costOverride // ignore: cast_nullable_to_non_nullable
as AbilityCost?,
  ));
}

/// Create a copy of AssignedAbility
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbilityCostCopyWith<$Res>? get costOverride {
    if (_self.costOverride == null) {
    return null;
  }

  return $AbilityCostCopyWith<$Res>(_self.costOverride!, (value) {
    return _then(_self.copyWith(costOverride: value));
  });
}
}


/// @nodoc
mixin _$SnapshotData {

 StatBlock get baseStats; StatBlock get calculatedStats; List<String> get titleIds; List<String> get equippedItems; List<AssignedAbility> get abilities; Demographics? get demographics;
/// Create a copy of SnapshotData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapshotDataCopyWith<SnapshotData> get copyWith => _$SnapshotDataCopyWithImpl<SnapshotData>(this as SnapshotData, _$identity);

  /// Serializes this SnapshotData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapshotData&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.calculatedStats, calculatedStats) || other.calculatedStats == calculatedStats)&&const DeepCollectionEquality().equals(other.titleIds, titleIds)&&const DeepCollectionEquality().equals(other.equippedItems, equippedItems)&&const DeepCollectionEquality().equals(other.abilities, abilities)&&(identical(other.demographics, demographics) || other.demographics == demographics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseStats,calculatedStats,const DeepCollectionEquality().hash(titleIds),const DeepCollectionEquality().hash(equippedItems),const DeepCollectionEquality().hash(abilities),demographics);

@override
String toString() {
  return 'SnapshotData(baseStats: $baseStats, calculatedStats: $calculatedStats, titleIds: $titleIds, equippedItems: $equippedItems, abilities: $abilities, demographics: $demographics)';
}


}

/// @nodoc
abstract mixin class $SnapshotDataCopyWith<$Res>  {
  factory $SnapshotDataCopyWith(SnapshotData value, $Res Function(SnapshotData) _then) = _$SnapshotDataCopyWithImpl;
@useResult
$Res call({
 StatBlock baseStats, StatBlock calculatedStats, List<String> titleIds, List<String> equippedItems, List<AssignedAbility> abilities, Demographics? demographics
});


$DemographicsCopyWith<$Res>? get demographics;

}
/// @nodoc
class _$SnapshotDataCopyWithImpl<$Res>
    implements $SnapshotDataCopyWith<$Res> {
  _$SnapshotDataCopyWithImpl(this._self, this._then);

  final SnapshotData _self;
  final $Res Function(SnapshotData) _then;

/// Create a copy of SnapshotData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseStats = null,Object? calculatedStats = null,Object? titleIds = null,Object? equippedItems = null,Object? abilities = null,Object? demographics = freezed,}) {
  return _then(_self.copyWith(
baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as StatBlock,calculatedStats: null == calculatedStats ? _self.calculatedStats : calculatedStats // ignore: cast_nullable_to_non_nullable
as StatBlock,titleIds: null == titleIds ? _self.titleIds : titleIds // ignore: cast_nullable_to_non_nullable
as List<String>,equippedItems: null == equippedItems ? _self.equippedItems : equippedItems // ignore: cast_nullable_to_non_nullable
as List<String>,abilities: null == abilities ? _self.abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<AssignedAbility>,demographics: freezed == demographics ? _self.demographics : demographics // ignore: cast_nullable_to_non_nullable
as Demographics?,
  ));
}
/// Create a copy of SnapshotData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DemographicsCopyWith<$Res>? get demographics {
    if (_self.demographics == null) {
    return null;
  }

  return $DemographicsCopyWith<$Res>(_self.demographics!, (value) {
    return _then(_self.copyWith(demographics: value));
  });
}
}


/// Adds pattern-matching-related methods to [SnapshotData].
extension SnapshotDataPatterns on SnapshotData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapshotData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapshotData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapshotData value)  $default,){
final _that = this;
switch (_that) {
case _SnapshotData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapshotData value)?  $default,){
final _that = this;
switch (_that) {
case _SnapshotData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatBlock baseStats,  StatBlock calculatedStats,  List<String> titleIds,  List<String> equippedItems,  List<AssignedAbility> abilities,  Demographics? demographics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapshotData() when $default != null:
return $default(_that.baseStats,_that.calculatedStats,_that.titleIds,_that.equippedItems,_that.abilities,_that.demographics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatBlock baseStats,  StatBlock calculatedStats,  List<String> titleIds,  List<String> equippedItems,  List<AssignedAbility> abilities,  Demographics? demographics)  $default,) {final _that = this;
switch (_that) {
case _SnapshotData():
return $default(_that.baseStats,_that.calculatedStats,_that.titleIds,_that.equippedItems,_that.abilities,_that.demographics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatBlock baseStats,  StatBlock calculatedStats,  List<String> titleIds,  List<String> equippedItems,  List<AssignedAbility> abilities,  Demographics? demographics)?  $default,) {final _that = this;
switch (_that) {
case _SnapshotData() when $default != null:
return $default(_that.baseStats,_that.calculatedStats,_that.titleIds,_that.equippedItems,_that.abilities,_that.demographics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapshotData implements SnapshotData {
  const _SnapshotData({required this.baseStats, required this.calculatedStats, final  List<String> titleIds = const <String>[], final  List<String> equippedItems = const <String>[], final  List<AssignedAbility> abilities = const <AssignedAbility>[], this.demographics}): _titleIds = titleIds,_equippedItems = equippedItems,_abilities = abilities;
  factory _SnapshotData.fromJson(Map<String, dynamic> json) => _$SnapshotDataFromJson(json);

@override final  StatBlock baseStats;
@override final  StatBlock calculatedStats;
 final  List<String> _titleIds;
@override@JsonKey() List<String> get titleIds {
  if (_titleIds is EqualUnmodifiableListView) return _titleIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_titleIds);
}

 final  List<String> _equippedItems;
@override@JsonKey() List<String> get equippedItems {
  if (_equippedItems is EqualUnmodifiableListView) return _equippedItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equippedItems);
}

 final  List<AssignedAbility> _abilities;
@override@JsonKey() List<AssignedAbility> get abilities {
  if (_abilities is EqualUnmodifiableListView) return _abilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_abilities);
}

@override final  Demographics? demographics;

/// Create a copy of SnapshotData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapshotDataCopyWith<_SnapshotData> get copyWith => __$SnapshotDataCopyWithImpl<_SnapshotData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapshotDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapshotData&&(identical(other.baseStats, baseStats) || other.baseStats == baseStats)&&(identical(other.calculatedStats, calculatedStats) || other.calculatedStats == calculatedStats)&&const DeepCollectionEquality().equals(other._titleIds, _titleIds)&&const DeepCollectionEquality().equals(other._equippedItems, _equippedItems)&&const DeepCollectionEquality().equals(other._abilities, _abilities)&&(identical(other.demographics, demographics) || other.demographics == demographics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,baseStats,calculatedStats,const DeepCollectionEquality().hash(_titleIds),const DeepCollectionEquality().hash(_equippedItems),const DeepCollectionEquality().hash(_abilities),demographics);

@override
String toString() {
  return 'SnapshotData(baseStats: $baseStats, calculatedStats: $calculatedStats, titleIds: $titleIds, equippedItems: $equippedItems, abilities: $abilities, demographics: $demographics)';
}


}

/// @nodoc
abstract mixin class _$SnapshotDataCopyWith<$Res> implements $SnapshotDataCopyWith<$Res> {
  factory _$SnapshotDataCopyWith(_SnapshotData value, $Res Function(_SnapshotData) _then) = __$SnapshotDataCopyWithImpl;
@override @useResult
$Res call({
 StatBlock baseStats, StatBlock calculatedStats, List<String> titleIds, List<String> equippedItems, List<AssignedAbility> abilities, Demographics? demographics
});


@override $DemographicsCopyWith<$Res>? get demographics;

}
/// @nodoc
class __$SnapshotDataCopyWithImpl<$Res>
    implements _$SnapshotDataCopyWith<$Res> {
  __$SnapshotDataCopyWithImpl(this._self, this._then);

  final _SnapshotData _self;
  final $Res Function(_SnapshotData) _then;

/// Create a copy of SnapshotData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseStats = null,Object? calculatedStats = null,Object? titleIds = null,Object? equippedItems = null,Object? abilities = null,Object? demographics = freezed,}) {
  return _then(_SnapshotData(
baseStats: null == baseStats ? _self.baseStats : baseStats // ignore: cast_nullable_to_non_nullable
as StatBlock,calculatedStats: null == calculatedStats ? _self.calculatedStats : calculatedStats // ignore: cast_nullable_to_non_nullable
as StatBlock,titleIds: null == titleIds ? _self._titleIds : titleIds // ignore: cast_nullable_to_non_nullable
as List<String>,equippedItems: null == equippedItems ? _self._equippedItems : equippedItems // ignore: cast_nullable_to_non_nullable
as List<String>,abilities: null == abilities ? _self._abilities : abilities // ignore: cast_nullable_to_non_nullable
as List<AssignedAbility>,demographics: freezed == demographics ? _self.demographics : demographics // ignore: cast_nullable_to_non_nullable
as Demographics?,
  ));
}

/// Create a copy of SnapshotData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DemographicsCopyWith<$Res>? get demographics {
    if (_self.demographics == null) {
    return null;
  }

  return $DemographicsCopyWith<$Res>(_self.demographics!, (value) {
    return _then(_self.copyWith(demographics: value));
  });
}
}

// dart format on
