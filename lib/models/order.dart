import 'package:json_annotation/json_annotation.dart';

part 'order.g.dart';

@JsonSerializable()
class Order {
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

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

  Map<String, dynamic> toJson() => _$OrderToJson(this);
}
