import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:order_book_widget_riverpod/models/order_book.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

final orderBookProvider = StreamProvider.autoDispose<OrderBook>((ref) async* {
  final uri = Uri.parse(
    'wss://ws.bitmex.com/realtime?subscribe=instrument,orderBookL2_25:XBTUSD',
  );
  final channel = WebSocketChannel.connect(uri);

  ref.onDispose(() => channel.sink.close());

  var orderBook = OrderBook(buyOrders: {}, sellOrders: {});

  await for (final value in channel.stream) {
    final decoded = jsonDecode(value.toString());

    if (decoded["table"] == "orderBookL2_25") {
      final newBuyOrders = Map<int, dynamic>.from(orderBook.buyOrders);
      final newSellOrders = Map<int, dynamic>.from(orderBook.sellOrders);
      final newOrderBook = OrderBook(
        buyOrders: newBuyOrders,
        sellOrders: newSellOrders,
      );

      switch (decoded["action"]) {
        case "partial":
          newOrderBook.buyOrders.clear();
          newOrderBook.sellOrders.clear();
          newOrderBook.addOrders(decoded["data"]);
          break;
        case "insert":
        case "update":
          newOrderBook.addOrders(decoded["data"]);
          break;
        case "delete":
          newOrderBook.removeOrders(decoded["data"]);
          break;
      }

      orderBook = newOrderBook;
      yield orderBook;
    }
  }
});
