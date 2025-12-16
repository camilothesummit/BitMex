import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:order_book_widget_riverpod/providers/orders_provider.dart';
import 'package:order_book_widget_riverpod/widgets/order_list.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  @override
  Widget build(BuildContext context) {
    final orderBookAsync = ref.watch(orderBookProvider);

    return orderBookAsync.when(
      data: (orderBook) {
        final buyOrders = orderBook.sortBuyOrders();
        final sellOrders = orderBook.sortSellOrders();

        return Scaffold(
          appBar: AppBar(title: Text("Order Book")),
          body: Row(
            children: [
              OrdersList(orders: buyOrders),
              OrdersList(orders: sellOrders),
            ],
          ),
        );
      },
      loading: () => Scaffold(
        appBar: AppBar(title: Text("Order Book")),
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(title: Text("Order Book")),
        body: Center(child: Text('Error: $e')),
      ),
    );
  }
}
