import 'package:dart_mappable/dart_mappable.dart';
import 'package:order_book_widget_riverpod/models/order.dart';

part 'order_book_message.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderBookMessage with OrderBookMessageMappable {
  final String table;
  final String action;
  final List<Order> data;

  const OrderBookMessage({
    required this.table,
    required this.action,
    required this.data,
  });
}
