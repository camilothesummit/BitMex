import 'package:dart_mappable/dart_mappable.dart';
import 'order.dart';

part 'order_book.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderBook with OrderBookMappable {
  final Map<int, Order> buyOrders;
  final Map<int, Order> sellOrders;

  OrderBook({required this.buyOrders, required this.sellOrders});
}
