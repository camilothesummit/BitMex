class Order {
  final String symbol;
  final int id;
  final String side;
  final int size;
  final int price;
  final String timeStamp;

  const Order({
    required this.symbol,
    required this.id,
    required this.side,
    required this.size,
    required this.price,
    required this.timeStamp,
  });
}
