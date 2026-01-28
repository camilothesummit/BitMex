// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Order _$OrderFromJson(Map<String, dynamic> json) => Order(
  symbol: json['symbol'] as String,
  id: (json['id'] as num).toInt(),
  side: json['side'] as String,
  size: (json['size'] as num?)?.toInt(),
  price: (json['price'] as num).toInt(),
  timestamp: json['timestamp'] as String?,
);

Map<String, dynamic> _$OrderToJson(Order instance) => <String, dynamic>{
  'symbol': instance.symbol,
  'id': instance.id,
  'side': instance.side,
  'size': instance.size,
  'price': instance.price,
  'timestamp': instance.timestamp,
};
