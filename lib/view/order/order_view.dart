import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrderView extends ConsumerWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
        return DefaultTabController(
      length: 3, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          title: Text("My Order"),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(text: "Pending"),
              Tab(text: "Delivered"),
              Tab(text: "Cancelled"),
            ],
          ),
        ),
        body: TabBar(
  indicator: BoxDecoration(
    color: Colors.deepPurple,
    borderRadius: BorderRadius.circular(30),
  ),
  labelColor: Colors.white,
  unselectedLabelColor: Colors.grey,
  labelStyle: TextStyle(fontWeight: FontWeight.bold),
  tabs: [
    Tab(text: "Pending"),
    Tab(text: "Delivered"),
    Tab(text: "Cancelled"),
  ],
)
      ),
    );

  }
}
class OrderComponent extends ConsumerWidget {
  const OrderComponent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(

    );
  }
}