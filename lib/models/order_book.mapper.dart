// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_book.dart';

class OrderBookMapper extends ClassMapperBase<OrderBook> {
  OrderBookMapper._();

  static OrderBookMapper? _instance;
  static OrderBookMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OrderBookMapper._());
      OrderMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'OrderBook';

  static Map<int, Order> _$buyOrders(OrderBook v) => v.buyOrders;
  static const Field<OrderBook, Map<int, Order>> _f$buyOrders = Field(
    'buyOrders',
    _$buyOrders,
    key: r'buy_orders',
  );
  static Map<int, Order> _$sellOrders(OrderBook v) => v.sellOrders;
  static const Field<OrderBook, Map<int, Order>> _f$sellOrders = Field(
    'sellOrders',
    _$sellOrders,
    key: r'sell_orders',
  );

  @override
  final MappableFields<OrderBook> fields = const {
    #buyOrders: _f$buyOrders,
    #sellOrders: _f$sellOrders,
  };

  static OrderBook _instantiate(DecodingData data) {
    return OrderBook(
      buyOrders: data.dec(_f$buyOrders),
      sellOrders: data.dec(_f$sellOrders),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static OrderBook fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OrderBook>(map);
  }

  static OrderBook fromJson(String json) {
    return ensureInitialized().decodeJson<OrderBook>(json);
  }
}

mixin OrderBookMappable {
  String toJson() {
    return OrderBookMapper.ensureInitialized().encodeJson<OrderBook>(
      this as OrderBook,
    );
  }

  Map<String, dynamic> toMap() {
    return OrderBookMapper.ensureInitialized().encodeMap<OrderBook>(
      this as OrderBook,
    );
  }

  OrderBookCopyWith<OrderBook, OrderBook, OrderBook> get copyWith =>
      _OrderBookCopyWithImpl<OrderBook, OrderBook>(
        this as OrderBook,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return OrderBookMapper.ensureInitialized().stringifyValue(
      this as OrderBook,
    );
  }

  @override
  bool operator ==(Object other) {
    return OrderBookMapper.ensureInitialized().equalsValue(
      this as OrderBook,
      other,
    );
  }

  @override
  int get hashCode {
    return OrderBookMapper.ensureInitialized().hashValue(this as OrderBook);
  }
}

extension OrderBookValueCopy<$R, $Out> on ObjectCopyWith<$R, OrderBook, $Out> {
  OrderBookCopyWith<$R, OrderBook, $Out> get $asOrderBook =>
      $base.as((v, t, t2) => _OrderBookCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class OrderBookCopyWith<$R, $In extends OrderBook, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  MapCopyWith<$R, int, Order, OrderCopyWith<$R, Order, Order>> get buyOrders;
  MapCopyWith<$R, int, Order, OrderCopyWith<$R, Order, Order>> get sellOrders;
  $R call({Map<int, Order>? buyOrders, Map<int, Order>? sellOrders});
  OrderBookCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _OrderBookCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderBook, $Out>
    implements OrderBookCopyWith<$R, OrderBook, $Out> {
  _OrderBookCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderBook> $mapper =
      OrderBookMapper.ensureInitialized();
  @override
  MapCopyWith<$R, int, Order, OrderCopyWith<$R, Order, Order>> get buyOrders =>
      MapCopyWith(
        $value.buyOrders,
        (v, t) => v.copyWith.$chain(t),
        (v) => call(buyOrders: v),
      );
  @override
  MapCopyWith<$R, int, Order, OrderCopyWith<$R, Order, Order>> get sellOrders =>
      MapCopyWith(
        $value.sellOrders,
        (v, t) => v.copyWith.$chain(t),
        (v) => call(sellOrders: v),
      );
  @override
  $R call({Map<int, Order>? buyOrders, Map<int, Order>? sellOrders}) => $apply(
    FieldCopyWithData({
      if (buyOrders != null) #buyOrders: buyOrders,
      if (sellOrders != null) #sellOrders: sellOrders,
    }),
  );
  @override
  OrderBook $make(CopyWithData data) => OrderBook(
    buyOrders: data.get(#buyOrders, or: $value.buyOrders),
    sellOrders: data.get(#sellOrders, or: $value.sellOrders),
  );

  @override
  OrderBookCopyWith<$R2, OrderBook, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _OrderBookCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

