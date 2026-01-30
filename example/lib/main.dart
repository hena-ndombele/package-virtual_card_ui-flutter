import 'package:flutter/material.dart';
import 'package:virtual_card_ui/virtual_card_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  double balance = 1200;
  bool showPan = false;
  CardBrand brand = CardBrand.visa;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[900],
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              VirtualCard(
                card: VirtualCardModel(
                  cardNumber: "4111111111111111",
                  cardHolder: "HENA NDOMBELE",
                  expiryDate: "12/28",
                  cvv: "123",
                  balance: balance,
                  brand: brand,
                ),
                enableFlip: true,
                showBalance: true,
                showPan: showPan,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    showPan = !showPan;
                  });
                },
                child: Text(showPan ? "Masquer PAN" : "Afficher PAN"),
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    brand = brand == CardBrand.visa
                        ? CardBrand.mastercard
                        : CardBrand.visa;
                  });
                },
                child: const Text("Changer de carte"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
