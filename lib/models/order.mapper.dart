// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order.dart';

class OrderMapper extends ClassMapperBase<Order> {
  OrderMapper._();

  static OrderMapper? _instance;
  static OrderMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OrderMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'Order';

  static String _$symbol(Order v) => v.symbol;
  static const Field<Order, String> _f$symbol = Field('symbol', _$symbol);
  static int _$id(Order v) => v.id;
  static const Field<Order, int> _f$id = Field('id', _$id);
  static String _$side(Order v) => v.side;
  static const Field<Order, String> _f$side = Field('side', _$side);
  static int? _$size(Order v) => v.size;
  static const Field<Order, int> _f$size = Field('size', _$size, opt: true);
  static int _$price(Order v) => v.price;
  static const Field<Order, int> _f$price = Field('price', _$price);
  static String? _$timestamp(Order v) => v.timestamp;
  static const Field<Order, String> _f$timestamp = Field(
    'timestamp',
    _$timestamp,
    opt: true,
  );

  @override
  final MappableFields<Order> fields = const {
    #symbol: _f$symbol,
    #id: _f$id,
    #side: _f$side,
    #size: _f$size,
    #price: _f$price,
    #timestamp: _f$timestamp,
  };

  static Order _instantiate(DecodingData data) {
    return Order(
      symbol: data.dec(_f$symbol),
      id: data.dec(_f$id),
      side: data.dec(_f$side),
      size: data.dec(_f$size),
      price: data.dec(_f$price),
      timestamp: data.dec(_f$timestamp),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Order fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Order>(map);
  }

  static Order fromJson(String json) {
    return ensureInitialized().decodeJson<Order>(json);
  }
}

mixin OrderMappable {
  String toJson() {
    return OrderMapper.ensureInitialized().encodeJson<Order>(this as Order);
  }

  Map<String, dynamic> toMap() {
    return OrderMapper.ensureInitialized().encodeMap<Order>(this as Order);
  }

  OrderCopyWith<Order, Order, Order> get copyWith =>
      _OrderCopyWithImpl<Order, Order>(this as Order, $identity, $identity);
  @override
  String toString() {
    return OrderMapper.ensureInitialized().stringifyValue(this as Order);
  }

  @override
  bool operator ==(Object other) {
    return OrderMapper.ensureInitialized().equalsValue(this as Order, other);
  }

  @override
  int get hashCode {
    return OrderMapper.ensureInitialized().hashValue(this as Order);
  }
}

extension OrderValueCopy<$R, $Out> on ObjectCopyWith<$R, Order, $Out> {
  OrderCopyWith<$R, Order, $Out> get $asOrder =>
      $base.as((v, t, t2) => _OrderCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class OrderCopyWith<$R, $In extends Order, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? symbol,
    int? id,
    String? side,
    int? size,
    int? price,
    String? timestamp,
  });
  OrderCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _OrderCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Order, $Out>
    implements OrderCopyWith<$R, Order, $Out> {
  _OrderCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Order> $mapper = OrderMapper.ensureInitialized();
  @override
  $R call({
    String? symbol,
    int? id,
    String? side,
    Object? size = $none,
    int? price,
    Object? timestamp = $none,
  }) => $apply(
    FieldCopyWithData({
      if (symbol != null) #symbol: symbol,
      if (id != null) #id: id,
      if (side != null) #side: side,
      if (size != $none) #size: size,
      if (price != null) #price: price,
      if (timestamp != $none) #timestamp: timestamp,
    }),
  );
  @override
  Order $make(CopyWithData data) => Order(
    symbol: data.get(#symbol, or: $value.symbol),
    id: data.get(#id, or: $value.id),
    side: data.get(#side, or: $value.side),
    size: data.get(#size, or: $value.size),
    price: data.get(#price, or: $value.price),
    timestamp: data.get(#timestamp, or: $value.timestamp),
  );

  @override
  OrderCopyWith<$R2, Order, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _OrderCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

