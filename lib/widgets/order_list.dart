import 'package:flutter/material.dart';
import 'package:order_book_widget_riverpod/models/order.dart';

class OrdersList extends StatefulWidget {
  final List<Order> orders;

  const OrdersList({super.key, required this.orders});

  @override
  State<OrdersList> createState() => _OrdersListState();
}

class _OrdersListState extends State<OrdersList> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: DataTable(
        columns: const [DataColumn(label: Text("Precio"))],
        rows: widget.orders.map((order) {
          return DataRow(
            cells: [
              DataCell(
                Text(
                  order.price.toString(),
                  style: TextStyle(
                    color: order.side == "Buy" ? Colors.green : Colors.red,
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
