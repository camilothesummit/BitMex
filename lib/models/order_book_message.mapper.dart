// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_book_message.dart';

class OrderBookMessageMapper extends ClassMapperBase<OrderBookMessage> {
  OrderBookMessageMapper._();

  static OrderBookMessageMapper? _instance;
  static OrderBookMessageMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OrderBookMessageMapper._());
      OrderMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'OrderBookMessage';

  static String _$table(OrderBookMessage v) => v.table;
  static const Field<OrderBookMessage, String> _f$table = Field(
    'table',
    _$table,
  );
  static String _$action(OrderBookMessage v) => v.action;
  static const Field<OrderBookMessage, String> _f$action = Field(
    'action',
    _$action,
  );
  static List<Order> _$data(OrderBookMessage v) => v.data;
  static const Field<OrderBookMessage, List<Order>> _f$data = Field(
    'data',
    _$data,
  );

  @override
  final MappableFields<OrderBookMessage> fields = const {
    #table: _f$table,
    #action: _f$action,
    #data: _f$data,
  };

  static OrderBookMessage _instantiate(DecodingData data) {
    return OrderBookMessage(
      table: data.dec(_f$table),
      action: data.dec(_f$action),
      data: data.dec(_f$data),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static OrderBookMessage fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OrderBookMessage>(map);
  }

  static OrderBookMessage fromJson(String json) {
    return ensureInitialized().decodeJson<OrderBookMessage>(json);
  }
}

mixin OrderBookMessageMappable {
  String toJson() {
    return OrderBookMessageMapper.ensureInitialized()
        .encodeJson<OrderBookMessage>(this as OrderBookMessage);
  }

  Map<String, dynamic> toMap() {
    return OrderBookMessageMapper.ensureInitialized()
        .encodeMap<OrderBookMessage>(this as OrderBookMessage);
  }

  OrderBookMessageCopyWith<OrderBookMessage, OrderBookMessage, OrderBookMessage>
  get copyWith =>
      _OrderBookMessageCopyWithImpl<OrderBookMessage, OrderBookMessage>(
        this as OrderBookMessage,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return OrderBookMessageMapper.ensureInitialized().stringifyValue(
      this as OrderBookMessage,
    );
  }

  @override
  bool operator ==(Object other) {
    return OrderBookMessageMapper.ensureInitialized().equalsValue(
      this as OrderBookMessage,
      other,
    );
  }

  @override
  int get hashCode {
    return OrderBookMessageMapper.ensureInitialized().hashValue(
      this as OrderBookMessage,
    );
  }
}

extension OrderBookMessageValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OrderBookMessage, $Out> {
  OrderBookMessageCopyWith<$R, OrderBookMessage, $Out>
  get $asOrderBookMessage =>
      $base.as((v, t, t2) => _OrderBookMessageCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class OrderBookMessageCopyWith<$R, $In extends OrderBookMessage, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, Order, OrderCopyWith<$R, Order, Order>> get data;
  $R call({String? table, String? action, List<Order>? data});
  OrderBookMessageCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _OrderBookMessageCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderBookMessage, $Out>
    implements OrderBookMessageCopyWith<$R, OrderBookMessage, $Out> {
  _OrderBookMessageCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderBookMessage> $mapper =
      OrderBookMessageMapper.ensureInitialized();
  @override
  ListCopyWith<$R, Order, OrderCopyWith<$R, Order, Order>> get data =>
      ListCopyWith(
        $value.data,
        (v, t) => v.copyWith.$chain(t),
        (v) => call(data: v),
      );
  @override
  $R call({String? table, String? action, List<Order>? data}) => $apply(
    FieldCopyWithData({
      if (table != null) #table: table,
      if (action != null) #action: action,
      if (data != null) #data: data,
    }),
  );
  @override
  OrderBookMessage $make(CopyWithData data) => OrderBookMessage(
    table: data.get(#table, or: $value.table),
    action: data.get(#action, or: $value.action),
    data: data.get(#data, or: $value.data),
  );

  @override
  OrderBookMessageCopyWith<$R2, OrderBookMessage, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _OrderBookMessageCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

