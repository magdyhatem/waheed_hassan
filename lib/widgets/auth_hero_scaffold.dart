import 'package:flutter/material.dart';

/// Shared auth scaffold with a dark-tinted hero image and a rounded white bottom card.
class AuthHeroScaffold extends StatelessWidget {
  final double heroHeightFactor;
  final double cardTopFactor;
  final Widget child;

  const AuthHeroScaffold({
    super.key,
    required this.heroHeightFactor,
    required this.cardTopFactor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final cardTop = screenHeight * cardTopFactor;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                height: screenHeight * heroHeightFactor,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/image_rouls.jpg',
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.45),
                            Colors.black.withValues(alpha: 0.35),
                            Colors.black.withValues(alpha: 0.50),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: cardTop),
                constraints: BoxConstraints(
                  minHeight: screenHeight - cardTop,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: SafeArea(
                  top: false,
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
