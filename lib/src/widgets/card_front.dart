import 'package:flutter/material.dart';
import '../models/virtual_card_model.dart';
import '../themes/card_themes.dart';
import '../utils/card_formatter.dart';

class CardFront extends StatelessWidget {
  final VirtualCardModel card;
  final bool showPan;

  const CardFront({super.key, required this.card, this.showPan = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: getCardGradient(card.brand),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            card.brand == CardBrand.visa ? "VISA" : "MASTERCARD",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          Text(
            showPan ? card.cardNumber : maskCardNumber(card.cardNumber),
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              letterSpacing: 2,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                card.cardHolder.toUpperCase(),
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              Text(
                card.expiryDate,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
