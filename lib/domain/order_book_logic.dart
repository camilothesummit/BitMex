import 'package:flutter/foundation.dart';
import 'package:order_book_widget_riverpod/models/order.dart';
import 'package:order_book_widget_riverpod/models/order_book.dart';

OrderBook applyOrderBookAction(
  OrderBook current,
  String action,
  List<dynamic> data,
) {
  final buyOrders = Map<int, Order>.from(current.buyOrders);
  final sellOrders = Map<int, Order>.from(current.sellOrders);

  switch (action) {
    case 'partial':
      buyOrders.clear();
      sellOrders.clear();
      _addOrders(buyOrders, sellOrders, data);
      break;

    case 'insert':
    case 'update':
      _addOrders(buyOrders, sellOrders, data);
      break;

    case 'delete':
      _removeOrders(buyOrders, sellOrders, data);
      break;
  }

  return current.copyWith(buyOrders: buyOrders, sellOrders: sellOrders);
}

void _addOrders(
  Map<int, Order> buyOrders,
  Map<int, Order> sellOrders,
  List<dynamic> data,
) {
  for (final item in data) {
    final order = Order.fromJson(item);
    if (order.side == 'Buy') {
      buyOrders[order.id] = order;
    } else if (order.side == 'Sell') {
      sellOrders[order.id] = order;
    }
  }
}

void _removeOrders(
  Map<int, Order> buyOrders,
  Map<int, Order> sellOrders,
  List<dynamic> data,
) {
  for (final item in data) {
    final order = Order.fromJson(item);
    if (order.side == 'Buy') {
      buyOrders.remove(order.id);
    } else if (order.side == 'Sell') {
      sellOrders.remove(order.id);
    }
  }
}

extension OrderBookSorting on OrderBook {
  List<Order> get sortedBuyOrders {
    final list = buyOrders.values.toList();
    list.sort((a, b) => b.price.compareTo(a.price));
    return list;
  }

  List<Order> get sortedSellOrders {
    final list = sellOrders.values.toList();
    list.sort((a, b) => a.price.compareTo(b.price));
    return list;
  }
}
