import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Cart page',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}