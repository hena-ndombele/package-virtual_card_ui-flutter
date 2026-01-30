enum CardBrand { visa, mastercard }

class VirtualCardModel {
  final String cardNumber;
  final String cardHolder;
  final String expiryDate;
  final String cvv;
  final double balance;
  final CardBrand brand;

  const VirtualCardModel({
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.cvv,
    required this.balance,
    required this.brand,
  });
}
