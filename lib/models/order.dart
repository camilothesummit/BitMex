import 'package:dart_mappable/dart_mappable.dart';

part 'order.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class Order with OrderMappable {
  final String symbol;
  final int id;
  final String side;
  final int? size;
  final int price;
  final String? timestamp;

  const Order({
    required this.symbol,
    required this.id,
    required this.side,
    this.size,
    required this.price,
    this.timestamp,
  });
}
