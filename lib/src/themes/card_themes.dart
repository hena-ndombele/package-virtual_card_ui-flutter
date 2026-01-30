import 'package:flutter/material.dart';
import '../models/virtual_card_model.dart';

LinearGradient getCardGradient(CardBrand brand) {
  switch (brand) {
    case CardBrand.visa:
      return LinearGradient(
        colors: [Color(0xFF1A1F71), Color(0xFF3A4ED5)],
      );
    case CardBrand.mastercard:
      return LinearGradient(
        colors: [Color(0xFFEB001B), Color(0xFFF79E1B)],
      );
  }
}
