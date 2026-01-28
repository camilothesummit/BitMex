import 'package:freezed_annotation/freezed_annotation.dart';
import 'order.dart';

part 'order_book.freezed.dart';

@freezed
abstract class OrderBook with _$OrderBook {
  const factory OrderBook({
    required Map<int, Order> buyOrders,
    required Map<int, Order> sellOrders,
  }) = _OrderBook;
}
