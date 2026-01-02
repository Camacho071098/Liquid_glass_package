import 'package:flutter/material.dart';

class Glass extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadiusGeometry borderRadius;
  final double blur;
  final BoxBorder? border;

  const Glass({
    super.key,
    required this.child,
    this.padding = .zero,
    this.borderRadius = .zero,
    this.blur = 20,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: .blur(
          sigmaX: blur,
          sigmaY: blur,
        ),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: border ??
                Border.all(
                  color: Colors.white.withAlpha(65),
                  width: 1,
                ),
            gradient: LinearGradient(
              begin: .topCenter,
              end: .bottomCenter,
              colors: [
                Colors.white.withAlpha(75),
                Colors.transparent,
                Colors.black.withAlpha(75),
              ],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}