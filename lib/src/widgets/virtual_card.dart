import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Pour le retour haptique
import '../models/virtual_card_model.dart';
import 'card_front.dart';
import 'card_back.dart';

class VirtualCard extends StatefulWidget {
  final VirtualCardModel card;
  final bool enableFlip;
  final bool showBalance;
  final bool showPan;

  const VirtualCard({
    super.key,
    required this.card,
    this.enableFlip = true,
    this.showBalance = true,
    this.showPan = false,
  });

  @override
  State<VirtualCard> createState() => _VirtualCardState();
}

class _VirtualCardState extends State<VirtualCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    // Utilisation d'un Tween pour une gestion fluide de l'angle
    _animation = Tween<double>(begin: 0, end: pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );
  }

  void _toggleCard() {
    if (!widget.enableFlip || _controller.isAnimating) return;

    // Feedback haptique pour une sensation "Premium"
    HapticFeedback.lightImpact();

    if (_controller.isCompleted) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleCard,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final double angle = _animation.value;
          final bool isFront = angle <= pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0012) // Perspective 3D
              ..rotateY(angle),
            child: isFront
                ? _buildFront()
                : _buildBack(),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    return CardFront(
      card: widget.card,
      showPan: widget.showPan,
    );
  }

  Widget _buildBack() {
    // On applique une rotation inverse de PI sur la face arrière
    // pour que le texte ne soit pas en miroir
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..rotateY(pi),
      child: CardBack(card: widget.card),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}