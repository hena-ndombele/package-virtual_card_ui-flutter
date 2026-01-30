# Virtual Card UI

A Flutter widget to display animated virtual credit cards with flip, PAN mask, and animated balance.

## Features
- Flip card front/back
- Mask PAN
- Show Visa / Mastercard theme
- Animate balance dynamically

## Usage

```dart
import 'package:virtual_card_ui/virtual_card_ui.dart';

VirtualCard(
  card: VirtualCardModel(
    cardNumber: "4111111111111111",
    cardHolder: "HENA NDOMBELE",
    expiryDate: "12/28",
    cvv: "123",
    balance: 1200.50,
    brand: CardBrand.visa,
  ),
  enableFlip: true,
  showBalance: true,
  showPan: false,
)
