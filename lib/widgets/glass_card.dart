import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

/// A self-contained glass card that includes its own LiquidGlassLayer.
/// Use this anywhere — no parent layer needed.
class GlassCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.borderRadius = 25,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidGlassLayer(
      settings: const LiquidGlassSettings(
        thickness: 12,
        blur: 6,
        lightIntensity: 0.6,
        glassColor: Color(0x28FFFFFF),
      ),
      child: LiquidGlass(
        shape: LiquidRoundedRectangle(borderRadius: borderRadius),
        child: child,
      ),
    );
  }
}

/// Self-contained oval glass button/icon container.
class GlassOval extends StatelessWidget {
  final Widget child;

  const GlassOval({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LiquidGlassLayer(
      settings: const LiquidGlassSettings(
        thickness: 10,
        blur: 5,
        lightIntensity: 0.7,
        glassColor: Color(0x22FFFFFF),
      ),
      child: LiquidGlass(
        shape: LiquidOval(),
        child: child,
      ),
    );
  }
}
