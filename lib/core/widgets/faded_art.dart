import 'package:flutter/material.dart';

/// One of FITNS's own illustrations (assets/art), melting into whatever is
/// behind it: clear on the side it fades from, solid on the other, and
/// fading out at the bottom. Purely decoration — not hit-tested, not read
/// out.
class FadedArt extends StatelessWidget {
  const FadedArt(
    this.asset, {
    super.key,
    this.opacity = 0.5,
    this.fadeFrom = 0,
    this.fadeTo = 0.6,
    this.fadeBottom = true,
    this.alignment = Alignment.centerRight,
  });

  final String asset;
  final double opacity;

  /// Across the width, left to right: clear up to [fadeFrom], solid from
  /// [fadeTo].
  final double fadeFrom;
  final double fadeTo;

  /// Fade out the bottom quarter too.
  final bool fadeBottom;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    Widget art = Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: alignment,
      excludeFromSemantics: true,
      gaplessPlayback: true,
    );
    if (fadeBottom) {
      art = ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (rect) => const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black, Colors.black, Colors.transparent],
          stops: [0, 0.7, 1],
        ).createShader(rect),
        child: art,
      );
    }
    return IgnorePointer(
      child: Opacity(
        opacity: opacity,
        child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (rect) => LinearGradient(
            colors: const [Colors.transparent, Colors.black],
            stops: [fadeFrom, fadeTo],
          ).createShader(rect),
          child: art,
        ),
      ),
    );
  }
}
