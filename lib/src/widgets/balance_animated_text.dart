import 'package:flutter/material.dart';

class BalanceAnimatedText extends StatelessWidget {
  final double balance;

  const BalanceAnimatedText({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: balance),
      duration: Duration(milliseconds: 800),
      builder: (_, value, __) {
        return Text(
          "\$${value.toStringAsFixed(2)}",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        );
      },
    );
  }
}
