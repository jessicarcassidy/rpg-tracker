// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ability_cost.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DurationVal {

 int get value; DurationUnit get unit;
/// Create a copy of DurationVal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DurationValCopyWith<DurationVal> get copyWith => _$DurationValCopyWithImpl<DurationVal>(this as DurationVal, _$identity);

  /// Serializes this DurationVal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DurationVal&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,unit);

@override
String toString() {
  return 'DurationVal(value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $DurationValCopyWith<$Res>  {
  factory $DurationValCopyWith(DurationVal value, $Res Function(DurationVal) _then) = _$DurationValCopyWithImpl;
@useResult
$Res call({
 int value, DurationUnit unit
});




}
/// @nodoc
class _$DurationValCopyWithImpl<$Res>
    implements $DurationValCopyWith<$Res> {
  _$DurationValCopyWithImpl(this._self, this._then);

  final DurationVal _self;
  final $Res Function(DurationVal) _then;

/// Create a copy of DurationVal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? unit = null,}) {
  return _then(_self.copyWith(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as DurationUnit,
  ));
}

}


/// Adds pattern-matching-related methods to [DurationVal].
extension DurationValPatterns on DurationVal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DurationVal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DurationVal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DurationVal value)  $default,){
final _that = this;
switch (_that) {
case _DurationVal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DurationVal value)?  $default,){
final _that = this;
switch (_that) {
case _DurationVal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int value,  DurationUnit unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DurationVal() when $default != null:
return $default(_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int value,  DurationUnit unit)  $default,) {final _that = this;
switch (_that) {
case _DurationVal():
return $default(_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int value,  DurationUnit unit)?  $default,) {final _that = this;
switch (_that) {
case _DurationVal() when $default != null:
return $default(_that.value,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DurationVal extends DurationVal {
  const _DurationVal({required this.value, required this.unit}): super._();
  factory _DurationVal.fromJson(Map<String, dynamic> json) => _$DurationValFromJson(json);

@override final  int value;
@override final  DurationUnit unit;

/// Create a copy of DurationVal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DurationValCopyWith<_DurationVal> get copyWith => __$DurationValCopyWithImpl<_DurationVal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DurationValToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DurationVal&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,unit);

@override
String toString() {
  return 'DurationVal(value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$DurationValCopyWith<$Res> implements $DurationValCopyWith<$Res> {
  factory _$DurationValCopyWith(_DurationVal value, $Res Function(_DurationVal) _then) = __$DurationValCopyWithImpl;
@override @useResult
$Res call({
 int value, DurationUnit unit
});




}
/// @nodoc
class __$DurationValCopyWithImpl<$Res>
    implements _$DurationValCopyWith<$Res> {
  __$DurationValCopyWithImpl(this._self, this._then);

  final _DurationVal _self;
  final $Res Function(_DurationVal) _then;

/// Create a copy of DurationVal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? unit = null,}) {
  return _then(_DurationVal(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as DurationUnit,
  ));
}


}


/// @nodoc
mixin _$MinStat {

 String get stat; int get value;
/// Create a copy of MinStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MinStatCopyWith<MinStat> get copyWith => _$MinStatCopyWithImpl<MinStat>(this as MinStat, _$identity);

  /// Serializes this MinStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MinStat&&(identical(other.stat, stat) || other.stat == stat)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stat,value);

@override
String toString() {
  return 'MinStat(stat: $stat, value: $value)';
}


}

/// @nodoc
abstract mixin class $MinStatCopyWith<$Res>  {
  factory $MinStatCopyWith(MinStat value, $Res Function(MinStat) _then) = _$MinStatCopyWithImpl;
@useResult
$Res call({
 String stat, int value
});




}
/// @nodoc
class _$MinStatCopyWithImpl<$Res>
    implements $MinStatCopyWith<$Res> {
  _$MinStatCopyWithImpl(this._self, this._then);

  final MinStat _self;
  final $Res Function(MinStat) _then;

/// Create a copy of MinStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stat = null,Object? value = null,}) {
  return _then(_self.copyWith(
stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MinStat].
extension MinStatPatterns on MinStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MinStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MinStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MinStat value)  $default,){
final _that = this;
switch (_that) {
case _MinStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MinStat value)?  $default,){
final _that = this;
switch (_that) {
case _MinStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stat,  int value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MinStat() when $default != null:
return $default(_that.stat,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stat,  int value)  $default,) {final _that = this;
switch (_that) {
case _MinStat():
return $default(_that.stat,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stat,  int value)?  $default,) {final _that = this;
switch (_that) {
case _MinStat() when $default != null:
return $default(_that.stat,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MinStat implements MinStat {
  const _MinStat({required this.stat, required this.value});
  factory _MinStat.fromJson(Map<String, dynamic> json) => _$MinStatFromJson(json);

@override final  String stat;
@override final  int value;

/// Create a copy of MinStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MinStatCopyWith<_MinStat> get copyWith => __$MinStatCopyWithImpl<_MinStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MinStatToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MinStat&&(identical(other.stat, stat) || other.stat == stat)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stat,value);

@override
String toString() {
  return 'MinStat(stat: $stat, value: $value)';
}


}

/// @nodoc
abstract mixin class _$MinStatCopyWith<$Res> implements $MinStatCopyWith<$Res> {
  factory _$MinStatCopyWith(_MinStat value, $Res Function(_MinStat) _then) = __$MinStatCopyWithImpl;
@override @useResult
$Res call({
 String stat, int value
});




}
/// @nodoc
class __$MinStatCopyWithImpl<$Res>
    implements _$MinStatCopyWith<$Res> {
  __$MinStatCopyWithImpl(this._self, this._then);

  final _MinStat _self;
  final $Res Function(_MinStat) _then;

/// Create a copy of MinStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stat = null,Object? value = null,}) {
  return _then(_MinStat(
stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CostComponent {

 int get amount; CostMode get mode; DurationVal? get interval;
/// Create a copy of CostComponent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostComponentCopyWith<CostComponent> get copyWith => _$CostComponentCopyWithImpl<CostComponent>(this as CostComponent, _$identity);

  /// Serializes this CostComponent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostComponent&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,mode,interval);

@override
String toString() {
  return 'CostComponent(amount: $amount, mode: $mode, interval: $interval)';
}


}

/// @nodoc
abstract mixin class $CostComponentCopyWith<$Res>  {
  factory $CostComponentCopyWith(CostComponent value, $Res Function(CostComponent) _then) = _$CostComponentCopyWithImpl;
@useResult
$Res call({
 int amount, CostMode mode, DurationVal? interval
});


$DurationValCopyWith<$Res>? get interval;

}
/// @nodoc
class _$CostComponentCopyWithImpl<$Res>
    implements $CostComponentCopyWith<$Res> {
  _$CostComponentCopyWithImpl(this._self, this._then);

  final CostComponent _self;
  final $Res Function(CostComponent) _then;

/// Create a copy of CostComponent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? mode = null,Object? interval = freezed,}) {
  return _then(_self.copyWith(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CostMode,interval: freezed == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as DurationVal?,
  ));
}
/// Create a copy of CostComponent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res>? get interval {
    if (_self.interval == null) {
    return null;
  }

  return $DurationValCopyWith<$Res>(_self.interval!, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}


/// Adds pattern-matching-related methods to [CostComponent].
extension CostComponentPatterns on CostComponent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostComponent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostComponent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostComponent value)  $default,){
final _that = this;
switch (_that) {
case _CostComponent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostComponent value)?  $default,){
final _that = this;
switch (_that) {
case _CostComponent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amount,  CostMode mode,  DurationVal? interval)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostComponent() when $default != null:
return $default(_that.amount,_that.mode,_that.interval);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amount,  CostMode mode,  DurationVal? interval)  $default,) {final _that = this;
switch (_that) {
case _CostComponent():
return $default(_that.amount,_that.mode,_that.interval);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amount,  CostMode mode,  DurationVal? interval)?  $default,) {final _that = this;
switch (_that) {
case _CostComponent() when $default != null:
return $default(_that.amount,_that.mode,_that.interval);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CostComponent implements CostComponent {
  const _CostComponent({required this.amount, required this.mode, this.interval});
  factory _CostComponent.fromJson(Map<String, dynamic> json) => _$CostComponentFromJson(json);

@override final  int amount;
@override final  CostMode mode;
@override final  DurationVal? interval;

/// Create a copy of CostComponent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostComponentCopyWith<_CostComponent> get copyWith => __$CostComponentCopyWithImpl<_CostComponent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostComponentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostComponent&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,mode,interval);

@override
String toString() {
  return 'CostComponent(amount: $amount, mode: $mode, interval: $interval)';
}


}

/// @nodoc
abstract mixin class _$CostComponentCopyWith<$Res> implements $CostComponentCopyWith<$Res> {
  factory _$CostComponentCopyWith(_CostComponent value, $Res Function(_CostComponent) _then) = __$CostComponentCopyWithImpl;
@override @useResult
$Res call({
 int amount, CostMode mode, DurationVal? interval
});


@override $DurationValCopyWith<$Res>? get interval;

}
/// @nodoc
class __$CostComponentCopyWithImpl<$Res>
    implements _$CostComponentCopyWith<$Res> {
  __$CostComponentCopyWithImpl(this._self, this._then);

  final _CostComponent _self;
  final $Res Function(_CostComponent) _then;

/// Create a copy of CostComponent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? mode = null,Object? interval = freezed,}) {
  return _then(_CostComponent(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as CostMode,interval: freezed == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as DurationVal?,
  ));
}

/// Create a copy of CostComponent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res>? get interval {
    if (_self.interval == null) {
    return null;
  }

  return $DurationValCopyWith<$Res>(_self.interval!, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}


/// @nodoc
mixin _$RecurringCost {

 int get amount; DurationVal get interval;
/// Create a copy of RecurringCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecurringCostCopyWith<RecurringCost> get copyWith => _$RecurringCostCopyWithImpl<RecurringCost>(this as RecurringCost, _$identity);

  /// Serializes this RecurringCost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecurringCost&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,interval);

@override
String toString() {
  return 'RecurringCost(amount: $amount, interval: $interval)';
}


}

/// @nodoc
abstract mixin class $RecurringCostCopyWith<$Res>  {
  factory $RecurringCostCopyWith(RecurringCost value, $Res Function(RecurringCost) _then) = _$RecurringCostCopyWithImpl;
@useResult
$Res call({
 int amount, DurationVal interval
});


$DurationValCopyWith<$Res> get interval;

}
/// @nodoc
class _$RecurringCostCopyWithImpl<$Res>
    implements $RecurringCostCopyWith<$Res> {
  _$RecurringCostCopyWithImpl(this._self, this._then);

  final RecurringCost _self;
  final $Res Function(RecurringCost) _then;

/// Create a copy of RecurringCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? interval = null,}) {
  return _then(_self.copyWith(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as DurationVal,
  ));
}
/// Create a copy of RecurringCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res> get interval {
  
  return $DurationValCopyWith<$Res>(_self.interval, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecurringCost].
extension RecurringCostPatterns on RecurringCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecurringCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecurringCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecurringCost value)  $default,){
final _that = this;
switch (_that) {
case _RecurringCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecurringCost value)?  $default,){
final _that = this;
switch (_that) {
case _RecurringCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amount,  DurationVal interval)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecurringCost() when $default != null:
return $default(_that.amount,_that.interval);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amount,  DurationVal interval)  $default,) {final _that = this;
switch (_that) {
case _RecurringCost():
return $default(_that.amount,_that.interval);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amount,  DurationVal interval)?  $default,) {final _that = this;
switch (_that) {
case _RecurringCost() when $default != null:
return $default(_that.amount,_that.interval);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecurringCost implements RecurringCost {
  const _RecurringCost({required this.amount, required this.interval});
  factory _RecurringCost.fromJson(Map<String, dynamic> json) => _$RecurringCostFromJson(json);

@override final  int amount;
@override final  DurationVal interval;

/// Create a copy of RecurringCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecurringCostCopyWith<_RecurringCost> get copyWith => __$RecurringCostCopyWithImpl<_RecurringCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecurringCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecurringCost&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.interval, interval) || other.interval == interval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,interval);

@override
String toString() {
  return 'RecurringCost(amount: $amount, interval: $interval)';
}


}

/// @nodoc
abstract mixin class _$RecurringCostCopyWith<$Res> implements $RecurringCostCopyWith<$Res> {
  factory _$RecurringCostCopyWith(_RecurringCost value, $Res Function(_RecurringCost) _then) = __$RecurringCostCopyWithImpl;
@override @useResult
$Res call({
 int amount, DurationVal interval
});


@override $DurationValCopyWith<$Res> get interval;

}
/// @nodoc
class __$RecurringCostCopyWithImpl<$Res>
    implements _$RecurringCostCopyWith<$Res> {
  __$RecurringCostCopyWithImpl(this._self, this._then);

  final _RecurringCost _self;
  final $Res Function(_RecurringCost) _then;

/// Create a copy of RecurringCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? interval = null,}) {
  return _then(_RecurringCost(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as DurationVal,
  ));
}

/// Create a copy of RecurringCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res> get interval {
  
  return $DurationValCopyWith<$Res>(_self.interval, (value) {
    return _then(_self.copyWith(interval: value));
  });
}
}


/// @nodoc
mixin _$SpawnerLevel {

 int get level; int get upgradeCost; int get upkeep;
/// Create a copy of SpawnerLevel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpawnerLevelCopyWith<SpawnerLevel> get copyWith => _$SpawnerLevelCopyWithImpl<SpawnerLevel>(this as SpawnerLevel, _$identity);

  /// Serializes this SpawnerLevel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpawnerLevel&&(identical(other.level, level) || other.level == level)&&(identical(other.upgradeCost, upgradeCost) || other.upgradeCost == upgradeCost)&&(identical(other.upkeep, upkeep) || other.upkeep == upkeep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,level,upgradeCost,upkeep);

@override
String toString() {
  return 'SpawnerLevel(level: $level, upgradeCost: $upgradeCost, upkeep: $upkeep)';
}


}

/// @nodoc
abstract mixin class $SpawnerLevelCopyWith<$Res>  {
  factory $SpawnerLevelCopyWith(SpawnerLevel value, $Res Function(SpawnerLevel) _then) = _$SpawnerLevelCopyWithImpl;
@useResult
$Res call({
 int level, int upgradeCost, int upkeep
});




}
/// @nodoc
class _$SpawnerLevelCopyWithImpl<$Res>
    implements $SpawnerLevelCopyWith<$Res> {
  _$SpawnerLevelCopyWithImpl(this._self, this._then);

  final SpawnerLevel _self;
  final $Res Function(SpawnerLevel) _then;

/// Create a copy of SpawnerLevel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? upgradeCost = null,Object? upkeep = null,}) {
  return _then(_self.copyWith(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,upgradeCost: null == upgradeCost ? _self.upgradeCost : upgradeCost // ignore: cast_nullable_to_non_nullable
as int,upkeep: null == upkeep ? _self.upkeep : upkeep // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SpawnerLevel].
extension SpawnerLevelPatterns on SpawnerLevel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpawnerLevel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpawnerLevel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpawnerLevel value)  $default,){
final _that = this;
switch (_that) {
case _SpawnerLevel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpawnerLevel value)?  $default,){
final _that = this;
switch (_that) {
case _SpawnerLevel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  int upgradeCost,  int upkeep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpawnerLevel() when $default != null:
return $default(_that.level,_that.upgradeCost,_that.upkeep);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  int upgradeCost,  int upkeep)  $default,) {final _that = this;
switch (_that) {
case _SpawnerLevel():
return $default(_that.level,_that.upgradeCost,_that.upkeep);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  int upgradeCost,  int upkeep)?  $default,) {final _that = this;
switch (_that) {
case _SpawnerLevel() when $default != null:
return $default(_that.level,_that.upgradeCost,_that.upkeep);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpawnerLevel implements SpawnerLevel {
  const _SpawnerLevel({required this.level, required this.upgradeCost, required this.upkeep});
  factory _SpawnerLevel.fromJson(Map<String, dynamic> json) => _$SpawnerLevelFromJson(json);

@override final  int level;
@override final  int upgradeCost;
@override final  int upkeep;

/// Create a copy of SpawnerLevel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpawnerLevelCopyWith<_SpawnerLevel> get copyWith => __$SpawnerLevelCopyWithImpl<_SpawnerLevel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpawnerLevelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpawnerLevel&&(identical(other.level, level) || other.level == level)&&(identical(other.upgradeCost, upgradeCost) || other.upgradeCost == upgradeCost)&&(identical(other.upkeep, upkeep) || other.upkeep == upkeep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,level,upgradeCost,upkeep);

@override
String toString() {
  return 'SpawnerLevel(level: $level, upgradeCost: $upgradeCost, upkeep: $upkeep)';
}


}

/// @nodoc
abstract mixin class _$SpawnerLevelCopyWith<$Res> implements $SpawnerLevelCopyWith<$Res> {
  factory _$SpawnerLevelCopyWith(_SpawnerLevel value, $Res Function(_SpawnerLevel) _then) = __$SpawnerLevelCopyWithImpl;
@override @useResult
$Res call({
 int level, int upgradeCost, int upkeep
});




}
/// @nodoc
class __$SpawnerLevelCopyWithImpl<$Res>
    implements _$SpawnerLevelCopyWith<$Res> {
  __$SpawnerLevelCopyWithImpl(this._self, this._then);

  final _SpawnerLevel _self;
  final $Res Function(_SpawnerLevel) _then;

/// Create a copy of SpawnerLevel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? upgradeCost = null,Object? upkeep = null,}) {
  return _then(_SpawnerLevel(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,upgradeCost: null == upgradeCost ? _self.upgradeCost : upgradeCost // ignore: cast_nullable_to_non_nullable
as int,upkeep: null == upkeep ? _self.upkeep : upkeep // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

AbilityCost _$AbilityCostFromJson(
  Map<String, dynamic> json
) {
        switch (json['subtype']) {
                  case 'skill_spell':
          return SkillSpellCost.fromJson(
            json
          );
                case 'trap':
          return TrapCost.fromJson(
            json
          );
                case 'spawner':
          return SpawnerCost.fromJson(
            json
          );
        
          default:
            return UnknownCost.fromJson(
  json
);
        }
      
}

/// @nodoc
mixin _$AbilityCost {



  /// Serializes this AbilityCost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbilityCost);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AbilityCost()';
}


}

/// @nodoc
class $AbilityCostCopyWith<$Res>  {
$AbilityCostCopyWith(AbilityCost _, $Res Function(AbilityCost) __);
}


/// Adds pattern-matching-related methods to [AbilityCost].
extension AbilityCostPatterns on AbilityCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SkillSpellCost value)?  skillSpell,TResult Function( TrapCost value)?  trap,TResult Function( SpawnerCost value)?  spawner,TResult Function( UnknownCost value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SkillSpellCost() when skillSpell != null:
return skillSpell(_that);case TrapCost() when trap != null:
return trap(_that);case SpawnerCost() when spawner != null:
return spawner(_that);case UnknownCost() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SkillSpellCost value)  skillSpell,required TResult Function( TrapCost value)  trap,required TResult Function( SpawnerCost value)  spawner,required TResult Function( UnknownCost value)  unknown,}){
final _that = this;
switch (_that) {
case SkillSpellCost():
return skillSpell(_that);case TrapCost():
return trap(_that);case SpawnerCost():
return spawner(_that);case UnknownCost():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SkillSpellCost value)?  skillSpell,TResult? Function( TrapCost value)?  trap,TResult? Function( SpawnerCost value)?  spawner,TResult? Function( UnknownCost value)?  unknown,}){
final _that = this;
switch (_that) {
case SkillSpellCost() when skillSpell != null:
return skillSpell(_that);case TrapCost() when trap != null:
return trap(_that);case SpawnerCost() when spawner != null:
return spawner(_that);case UnknownCost() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CostComponent? mana,  CostComponent? stamina,  DurationVal? cooldown)?  skillSpell,TResult Function( int placement,  RecurringCost upkeep,  DurationVal? cooldown)?  trap,TResult Function( List<SpawnerLevel> levels,  DurationVal upkeepInterval,  DurationVal? cooldown)?  spawner,TResult Function()?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SkillSpellCost() when skillSpell != null:
return skillSpell(_that.mana,_that.stamina,_that.cooldown);case TrapCost() when trap != null:
return trap(_that.placement,_that.upkeep,_that.cooldown);case SpawnerCost() when spawner != null:
return spawner(_that.levels,_that.upkeepInterval,_that.cooldown);case UnknownCost() when unknown != null:
return unknown();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CostComponent? mana,  CostComponent? stamina,  DurationVal? cooldown)  skillSpell,required TResult Function( int placement,  RecurringCost upkeep,  DurationVal? cooldown)  trap,required TResult Function( List<SpawnerLevel> levels,  DurationVal upkeepInterval,  DurationVal? cooldown)  spawner,required TResult Function()  unknown,}) {final _that = this;
switch (_that) {
case SkillSpellCost():
return skillSpell(_that.mana,_that.stamina,_that.cooldown);case TrapCost():
return trap(_that.placement,_that.upkeep,_that.cooldown);case SpawnerCost():
return spawner(_that.levels,_that.upkeepInterval,_that.cooldown);case UnknownCost():
return unknown();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CostComponent? mana,  CostComponent? stamina,  DurationVal? cooldown)?  skillSpell,TResult? Function( int placement,  RecurringCost upkeep,  DurationVal? cooldown)?  trap,TResult? Function( List<SpawnerLevel> levels,  DurationVal upkeepInterval,  DurationVal? cooldown)?  spawner,TResult? Function()?  unknown,}) {final _that = this;
switch (_that) {
case SkillSpellCost() when skillSpell != null:
return skillSpell(_that.mana,_that.stamina,_that.cooldown);case TrapCost() when trap != null:
return trap(_that.placement,_that.upkeep,_that.cooldown);case SpawnerCost() when spawner != null:
return spawner(_that.levels,_that.upkeepInterval,_that.cooldown);case UnknownCost() when unknown != null:
return unknown();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class SkillSpellCost extends AbilityCost {
  const SkillSpellCost({this.mana, this.stamina, this.cooldown, final  String? $type}): $type = $type ?? 'skill_spell',super._();
  factory SkillSpellCost.fromJson(Map<String, dynamic> json) => _$SkillSpellCostFromJson(json);

 final  CostComponent? mana;
 final  CostComponent? stamina;
 final  DurationVal? cooldown;

@JsonKey(name: 'subtype')
final String $type;


/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillSpellCostCopyWith<SkillSpellCost> get copyWith => _$SkillSpellCostCopyWithImpl<SkillSpellCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkillSpellCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkillSpellCost&&(identical(other.mana, mana) || other.mana == mana)&&(identical(other.stamina, stamina) || other.stamina == stamina)&&(identical(other.cooldown, cooldown) || other.cooldown == cooldown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mana,stamina,cooldown);

@override
String toString() {
  return 'AbilityCost.skillSpell(mana: $mana, stamina: $stamina, cooldown: $cooldown)';
}


}

/// @nodoc
abstract mixin class $SkillSpellCostCopyWith<$Res> implements $AbilityCostCopyWith<$Res> {
  factory $SkillSpellCostCopyWith(SkillSpellCost value, $Res Function(SkillSpellCost) _then) = _$SkillSpellCostCopyWithImpl;
@useResult
$Res call({
 CostComponent? mana, CostComponent? stamina, DurationVal? cooldown
});


$CostComponentCopyWith<$Res>? get mana;$CostComponentCopyWith<$Res>? get stamina;$DurationValCopyWith<$Res>? get cooldown;

}
/// @nodoc
class _$SkillSpellCostCopyWithImpl<$Res>
    implements $SkillSpellCostCopyWith<$Res> {
  _$SkillSpellCostCopyWithImpl(this._self, this._then);

  final SkillSpellCost _self;
  final $Res Function(SkillSpellCost) _then;

/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mana = freezed,Object? stamina = freezed,Object? cooldown = freezed,}) {
  return _then(SkillSpellCost(
mana: freezed == mana ? _self.mana : mana // ignore: cast_nullable_to_non_nullable
as CostComponent?,stamina: freezed == stamina ? _self.stamina : stamina // ignore: cast_nullable_to_non_nullable
as CostComponent?,cooldown: freezed == cooldown ? _self.cooldown : cooldown // ignore: cast_nullable_to_non_nullable
as DurationVal?,
  ));
}

/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CostComponentCopyWith<$Res>? get mana {
    if (_self.mana == null) {
    return null;
  }

  return $CostComponentCopyWith<$Res>(_self.mana!, (value) {
    return _then(_self.copyWith(mana: value));
  });
}/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CostComponentCopyWith<$Res>? get stamina {
    if (_self.stamina == null) {
    return null;
  }

  return $CostComponentCopyWith<$Res>(_self.stamina!, (value) {
    return _then(_self.copyWith(stamina: value));
  });
}/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res>? get cooldown {
    if (_self.cooldown == null) {
    return null;
  }

  return $DurationValCopyWith<$Res>(_self.cooldown!, (value) {
    return _then(_self.copyWith(cooldown: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class TrapCost extends AbilityCost {
  const TrapCost({required this.placement, required this.upkeep, this.cooldown, final  String? $type}): $type = $type ?? 'trap',super._();
  factory TrapCost.fromJson(Map<String, dynamic> json) => _$TrapCostFromJson(json);

 final  int placement;
 final  RecurringCost upkeep;
 final  DurationVal? cooldown;

@JsonKey(name: 'subtype')
final String $type;


/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrapCostCopyWith<TrapCost> get copyWith => _$TrapCostCopyWithImpl<TrapCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrapCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrapCost&&(identical(other.placement, placement) || other.placement == placement)&&(identical(other.upkeep, upkeep) || other.upkeep == upkeep)&&(identical(other.cooldown, cooldown) || other.cooldown == cooldown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,placement,upkeep,cooldown);

@override
String toString() {
  return 'AbilityCost.trap(placement: $placement, upkeep: $upkeep, cooldown: $cooldown)';
}


}

/// @nodoc
abstract mixin class $TrapCostCopyWith<$Res> implements $AbilityCostCopyWith<$Res> {
  factory $TrapCostCopyWith(TrapCost value, $Res Function(TrapCost) _then) = _$TrapCostCopyWithImpl;
@useResult
$Res call({
 int placement, RecurringCost upkeep, DurationVal? cooldown
});


$RecurringCostCopyWith<$Res> get upkeep;$DurationValCopyWith<$Res>? get cooldown;

}
/// @nodoc
class _$TrapCostCopyWithImpl<$Res>
    implements $TrapCostCopyWith<$Res> {
  _$TrapCostCopyWithImpl(this._self, this._then);

  final TrapCost _self;
  final $Res Function(TrapCost) _then;

/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? placement = null,Object? upkeep = null,Object? cooldown = freezed,}) {
  return _then(TrapCost(
placement: null == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as int,upkeep: null == upkeep ? _self.upkeep : upkeep // ignore: cast_nullable_to_non_nullable
as RecurringCost,cooldown: freezed == cooldown ? _self.cooldown : cooldown // ignore: cast_nullable_to_non_nullable
as DurationVal?,
  ));
}

/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurringCostCopyWith<$Res> get upkeep {
  
  return $RecurringCostCopyWith<$Res>(_self.upkeep, (value) {
    return _then(_self.copyWith(upkeep: value));
  });
}/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res>? get cooldown {
    if (_self.cooldown == null) {
    return null;
  }

  return $DurationValCopyWith<$Res>(_self.cooldown!, (value) {
    return _then(_self.copyWith(cooldown: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class SpawnerCost extends AbilityCost {
  const SpawnerCost({required final  List<SpawnerLevel> levels, required this.upkeepInterval, this.cooldown, final  String? $type}): _levels = levels,$type = $type ?? 'spawner',super._();
  factory SpawnerCost.fromJson(Map<String, dynamic> json) => _$SpawnerCostFromJson(json);

 final  List<SpawnerLevel> _levels;
 List<SpawnerLevel> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}

 final  DurationVal upkeepInterval;
 final  DurationVal? cooldown;

@JsonKey(name: 'subtype')
final String $type;


/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpawnerCostCopyWith<SpawnerCost> get copyWith => _$SpawnerCostCopyWithImpl<SpawnerCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpawnerCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpawnerCost&&const DeepCollectionEquality().equals(other._levels, _levels)&&(identical(other.upkeepInterval, upkeepInterval) || other.upkeepInterval == upkeepInterval)&&(identical(other.cooldown, cooldown) || other.cooldown == cooldown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_levels),upkeepInterval,cooldown);

@override
String toString() {
  return 'AbilityCost.spawner(levels: $levels, upkeepInterval: $upkeepInterval, cooldown: $cooldown)';
}


}

/// @nodoc
abstract mixin class $SpawnerCostCopyWith<$Res> implements $AbilityCostCopyWith<$Res> {
  factory $SpawnerCostCopyWith(SpawnerCost value, $Res Function(SpawnerCost) _then) = _$SpawnerCostCopyWithImpl;
@useResult
$Res call({
 List<SpawnerLevel> levels, DurationVal upkeepInterval, DurationVal? cooldown
});


$DurationValCopyWith<$Res> get upkeepInterval;$DurationValCopyWith<$Res>? get cooldown;

}
/// @nodoc
class _$SpawnerCostCopyWithImpl<$Res>
    implements $SpawnerCostCopyWith<$Res> {
  _$SpawnerCostCopyWithImpl(this._self, this._then);

  final SpawnerCost _self;
  final $Res Function(SpawnerCost) _then;

/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? levels = null,Object? upkeepInterval = null,Object? cooldown = freezed,}) {
  return _then(SpawnerCost(
levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<SpawnerLevel>,upkeepInterval: null == upkeepInterval ? _self.upkeepInterval : upkeepInterval // ignore: cast_nullable_to_non_nullable
as DurationVal,cooldown: freezed == cooldown ? _self.cooldown : cooldown // ignore: cast_nullable_to_non_nullable
as DurationVal?,
  ));
}

/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res> get upkeepInterval {
  
  return $DurationValCopyWith<$Res>(_self.upkeepInterval, (value) {
    return _then(_self.copyWith(upkeepInterval: value));
  });
}/// Create a copy of AbilityCost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DurationValCopyWith<$Res>? get cooldown {
    if (_self.cooldown == null) {
    return null;
  }

  return $DurationValCopyWith<$Res>(_self.cooldown!, (value) {
    return _then(_self.copyWith(cooldown: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class UnknownCost extends AbilityCost {
  const UnknownCost({final  String? $type}): $type = $type ?? 'unknown',super._();
  factory UnknownCost.fromJson(Map<String, dynamic> json) => _$UnknownCostFromJson(json);



@JsonKey(name: 'subtype')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$UnknownCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnknownCost);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AbilityCost.unknown()';
}


}





/// @nodoc
mixin _$AbilityRequirements {

 List<MinStat> get minStats; AbilityCost? get cost;
/// Create a copy of AbilityRequirements
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbilityRequirementsCopyWith<AbilityRequirements> get copyWith => _$AbilityRequirementsCopyWithImpl<AbilityRequirements>(this as AbilityRequirements, _$identity);

  /// Serializes this AbilityRequirements to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbilityRequirements&&const DeepCollectionEquality().equals(other.minStats, minStats)&&(identical(other.cost, cost) || other.cost == cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(minStats),cost);

@override
String toString() {
  return 'AbilityRequirements(minStats: $minStats, cost: $cost)';
}


}

/// @nodoc
abstract mixin class $AbilityRequirementsCopyWith<$Res>  {
  factory $AbilityRequirementsCopyWith(AbilityRequirements value, $Res Function(AbilityRequirements) _then) = _$AbilityRequirementsCopyWithImpl;
@useResult
$Res call({
 List<MinStat> minStats, AbilityCost? cost
});


$AbilityCostCopyWith<$Res>? get cost;

}
/// @nodoc
class _$AbilityRequirementsCopyWithImpl<$Res>
    implements $AbilityRequirementsCopyWith<$Res> {
  _$AbilityRequirementsCopyWithImpl(this._self, this._then);

  final AbilityRequirements _self;
  final $Res Function(AbilityRequirements) _then;

/// Create a copy of AbilityRequirements
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minStats = null,Object? cost = freezed,}) {
  return _then(_self.copyWith(
minStats: null == minStats ? _self.minStats : minStats // ignore: cast_nullable_to_non_nullable
as List<MinStat>,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as AbilityCost?,
  ));
}
/// Create a copy of AbilityRequirements
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbilityCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $AbilityCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}


/// Adds pattern-matching-related methods to [AbilityRequirements].
extension AbilityRequirementsPatterns on AbilityRequirements {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbilityRequirements value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbilityRequirements() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbilityRequirements value)  $default,){
final _that = this;
switch (_that) {
case _AbilityRequirements():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbilityRequirements value)?  $default,){
final _that = this;
switch (_that) {
case _AbilityRequirements() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MinStat> minStats,  AbilityCost? cost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbilityRequirements() when $default != null:
return $default(_that.minStats,_that.cost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MinStat> minStats,  AbilityCost? cost)  $default,) {final _that = this;
switch (_that) {
case _AbilityRequirements():
return $default(_that.minStats,_that.cost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MinStat> minStats,  AbilityCost? cost)?  $default,) {final _that = this;
switch (_that) {
case _AbilityRequirements() when $default != null:
return $default(_that.minStats,_that.cost);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbilityRequirements implements AbilityRequirements {
  const _AbilityRequirements({final  List<MinStat> minStats = const <MinStat>[], this.cost}): _minStats = minStats;
  factory _AbilityRequirements.fromJson(Map<String, dynamic> json) => _$AbilityRequirementsFromJson(json);

 final  List<MinStat> _minStats;
@override@JsonKey() List<MinStat> get minStats {
  if (_minStats is EqualUnmodifiableListView) return _minStats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_minStats);
}

@override final  AbilityCost? cost;

/// Create a copy of AbilityRequirements
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbilityRequirementsCopyWith<_AbilityRequirements> get copyWith => __$AbilityRequirementsCopyWithImpl<_AbilityRequirements>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbilityRequirementsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbilityRequirements&&const DeepCollectionEquality().equals(other._minStats, _minStats)&&(identical(other.cost, cost) || other.cost == cost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_minStats),cost);

@override
String toString() {
  return 'AbilityRequirements(minStats: $minStats, cost: $cost)';
}


}

/// @nodoc
abstract mixin class _$AbilityRequirementsCopyWith<$Res> implements $AbilityRequirementsCopyWith<$Res> {
  factory _$AbilityRequirementsCopyWith(_AbilityRequirements value, $Res Function(_AbilityRequirements) _then) = __$AbilityRequirementsCopyWithImpl;
@override @useResult
$Res call({
 List<MinStat> minStats, AbilityCost? cost
});


@override $AbilityCostCopyWith<$Res>? get cost;

}
/// @nodoc
class __$AbilityRequirementsCopyWithImpl<$Res>
    implements _$AbilityRequirementsCopyWith<$Res> {
  __$AbilityRequirementsCopyWithImpl(this._self, this._then);

  final _AbilityRequirements _self;
  final $Res Function(_AbilityRequirements) _then;

/// Create a copy of AbilityRequirements
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minStats = null,Object? cost = freezed,}) {
  return _then(_AbilityRequirements(
minStats: null == minStats ? _self._minStats : minStats // ignore: cast_nullable_to_non_nullable
as List<MinStat>,cost: freezed == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as AbilityCost?,
  ));
}

/// Create a copy of AbilityRequirements
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbilityCostCopyWith<$Res>? get cost {
    if (_self.cost == null) {
    return null;
  }

  return $AbilityCostCopyWith<$Res>(_self.cost!, (value) {
    return _then(_self.copyWith(cost: value));
  });
}
}

// dart format on
