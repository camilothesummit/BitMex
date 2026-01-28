import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:order_book_widget_riverpod/domain/order_book_logic.dart';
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
      orderBook = applyOrderBookAction(
        orderBook,
        decoded['action'],
        decoded['data'],
      );

      yield orderBook;
    }
  }
});
