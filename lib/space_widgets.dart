import 'package:flutter/material.dart';

const kCardColor = Color(0xFF102235);

BoxDecoration cardDecor([double radius = 20]) => BoxDecoration(
      color: kCardColor.withValues(alpha: 0.94),
      borderRadius: BorderRadius.circular(radius),
    );

class SpaceScaffold extends StatelessWidget {
  final PreferredSizeWidget appBar;
  final Widget body;
  final bool extendBehindAppBar;
  final double overlayOpacity;

  const SpaceScaffold({
    super.key,
    required this.appBar,
    required this.body,
    this.extendBehindAppBar = false,
    this.overlayOpacity = 0.42,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
        extendBodyBehindAppBar: extendBehindAppBar,
        appBar: appBar,
        body: Stack(children: [
          Positioned.fill(
            child: Image.asset('assets/images/space_bg.jpg', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: overlayOpacity)),
          ),
          body,
        ]),
      );
}
