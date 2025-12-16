class OrderBook {
  final Map<int, dynamic> buyOrders;
  final Map<int, dynamic> sellOrders;

  const OrderBook({required this.buyOrders, required this.sellOrders});

  void addOrders(List orders) {
    for (var order in orders) {
      if (order["side"] == "Buy") {
        buyOrders[order["id"]] = order;
      } else if (order["side"] == "Sell") {
        sellOrders[order["id"]] = order;
      }
    }
  }

  void removeOrders(List orders) {
    for (var order in orders) {
      if (order["side"] == "Buy") {
        buyOrders.remove(order["id"]);
      } else if (order["side"] == "Sell") {
        sellOrders.remove(order["id"]);
      }
    }
  }

  List<dynamic> sortBuyOrders() {
    return buyOrders.values.toList()
      ..sort((a, b) => b["price"].compareTo(a["price"]));
  }

  List<dynamic> sortSellOrders() {
    return sellOrders.values.toList()
      ..sort((a, b) => a["price"].compareTo(b["price"]));
  }
}
