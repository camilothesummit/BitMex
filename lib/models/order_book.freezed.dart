// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_book.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderBook {

 Map<int, Order> get buyOrders; Map<int, Order> get sellOrders;
/// Create a copy of OrderBook
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderBookCopyWith<OrderBook> get copyWith => _$OrderBookCopyWithImpl<OrderBook>(this as OrderBook, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderBook&&const DeepCollectionEquality().equals(other.buyOrders, buyOrders)&&const DeepCollectionEquality().equals(other.sellOrders, sellOrders));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(buyOrders),const DeepCollectionEquality().hash(sellOrders));

@override
String toString() {
  return 'OrderBook(buyOrders: $buyOrders, sellOrders: $sellOrders)';
}


}

/// @nodoc
abstract mixin class $OrderBookCopyWith<$Res>  {
  factory $OrderBookCopyWith(OrderBook value, $Res Function(OrderBook) _then) = _$OrderBookCopyWithImpl;
@useResult
$Res call({
 Map<int, Order> buyOrders, Map<int, Order> sellOrders
});




}
/// @nodoc
class _$OrderBookCopyWithImpl<$Res>
    implements $OrderBookCopyWith<$Res> {
  _$OrderBookCopyWithImpl(this._self, this._then);

  final OrderBook _self;
  final $Res Function(OrderBook) _then;

/// Create a copy of OrderBook
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? buyOrders = null,Object? sellOrders = null,}) {
  return _then(_self.copyWith(
buyOrders: null == buyOrders ? _self.buyOrders : buyOrders // ignore: cast_nullable_to_non_nullable
as Map<int, Order>,sellOrders: null == sellOrders ? _self.sellOrders : sellOrders // ignore: cast_nullable_to_non_nullable
as Map<int, Order>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderBook].
extension OrderBookPatterns on OrderBook {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderBook value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderBook() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderBook value)  $default,){
final _that = this;
switch (_that) {
case _OrderBook():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderBook value)?  $default,){
final _that = this;
switch (_that) {
case _OrderBook() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<int, Order> buyOrders,  Map<int, Order> sellOrders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderBook() when $default != null:
return $default(_that.buyOrders,_that.sellOrders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<int, Order> buyOrders,  Map<int, Order> sellOrders)  $default,) {final _that = this;
switch (_that) {
case _OrderBook():
return $default(_that.buyOrders,_that.sellOrders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<int, Order> buyOrders,  Map<int, Order> sellOrders)?  $default,) {final _that = this;
switch (_that) {
case _OrderBook() when $default != null:
return $default(_that.buyOrders,_that.sellOrders);case _:
  return null;

}
}

}

/// @nodoc


class _OrderBook implements OrderBook {
  const _OrderBook({required final  Map<int, Order> buyOrders, required final  Map<int, Order> sellOrders}): _buyOrders = buyOrders,_sellOrders = sellOrders;
  

 final  Map<int, Order> _buyOrders;
@override Map<int, Order> get buyOrders {
  if (_buyOrders is EqualUnmodifiableMapView) return _buyOrders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_buyOrders);
}

 final  Map<int, Order> _sellOrders;
@override Map<int, Order> get sellOrders {
  if (_sellOrders is EqualUnmodifiableMapView) return _sellOrders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sellOrders);
}


/// Create a copy of OrderBook
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderBookCopyWith<_OrderBook> get copyWith => __$OrderBookCopyWithImpl<_OrderBook>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderBook&&const DeepCollectionEquality().equals(other._buyOrders, _buyOrders)&&const DeepCollectionEquality().equals(other._sellOrders, _sellOrders));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_buyOrders),const DeepCollectionEquality().hash(_sellOrders));

@override
String toString() {
  return 'OrderBook(buyOrders: $buyOrders, sellOrders: $sellOrders)';
}


}

/// @nodoc
abstract mixin class _$OrderBookCopyWith<$Res> implements $OrderBookCopyWith<$Res> {
  factory _$OrderBookCopyWith(_OrderBook value, $Res Function(_OrderBook) _then) = __$OrderBookCopyWithImpl;
@override @useResult
$Res call({
 Map<int, Order> buyOrders, Map<int, Order> sellOrders
});




}
/// @nodoc
class __$OrderBookCopyWithImpl<$Res>
    implements _$OrderBookCopyWith<$Res> {
  __$OrderBookCopyWithImpl(this._self, this._then);

  final _OrderBook _self;
  final $Res Function(_OrderBook) _then;

/// Create a copy of OrderBook
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? buyOrders = null,Object? sellOrders = null,}) {
  return _then(_OrderBook(
buyOrders: null == buyOrders ? _self._buyOrders : buyOrders // ignore: cast_nullable_to_non_nullable
as Map<int, Order>,sellOrders: null == sellOrders ? _self._sellOrders : sellOrders // ignore: cast_nullable_to_non_nullable
as Map<int, Order>,
  ));
}


}

// dart format on
