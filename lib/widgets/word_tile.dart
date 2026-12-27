import 'package:flutter/material.dart';

import '../models.dart';
import '../theme.dart';

class WordTile extends StatelessWidget {
  const WordTile({
    super.key,
    required this.text,
    this.subtitle,
    required this.state,
    required this.onTap,
  });

  final String text;
  final String? subtitle;
  final WordVisual state;
  final VoidCallback? onTap;

  static const double primarySize = 19.5;
  static const double secondarySize = primarySize * 0.7;

  @override
  Widget build(BuildContext context) {
    final bg = switch (state) {
      WordVisual.idle => PairlyColors.surface,
      WordVisual.selected => PairlyColors.ink,
      WordVisual.wrong => PairlyColors.terraSoft,
      WordVisual.matched => PairlyColors.sage,
    };
    final fg = switch (state) {
      WordVisual.idle => PairlyColors.ink,
      WordVisual.selected => PairlyColors.surface,
      WordVisual.wrong => PairlyColors.terra,
      WordVisual.matched => PairlyColors.sageFg,
    };
    final border = switch (state) {
      WordVisual.idle => PairlyColors.line,
      WordVisual.selected => PairlyColors.ink,
      WordVisual.wrong => PairlyColors.terra,
      WordVisual.matched => PairlyColors.sage,
    };

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            constraints: const BoxConstraints(minHeight: 82),
            alignment: Alignment.center,
            padding: const EdgeInsets.fromLTRB(6, 8, 6, 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: border),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(2, 0, 12, 0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          text,
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.visible,
                          style: displayStyle(
                            size: primarySize,
                            color: fg,
                            height: 1.12,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          _FittedLine(
                            text: subtitle!,
                            size: secondarySize,
                            color: fg,
                            height: 1.1,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (state == WordVisual.matched)
                  const Positioned(
                    top: 1,
                    right: 1,
                    child:
                        Icon(Icons.check, size: 14, color: PairlyColors.sageFg),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FittedLine extends StatelessWidget {
  const _FittedLine({
    required this.text,
    required this.size,
    required this.color,
    required this.height,
  });

  final String text;
  final double size;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          textAlign: TextAlign.center,
          maxLines: 1,
          softWrap: false,
          style: displayStyle(
            size: size,
            color: color,
            height: height,
          ),
        ),
      ),
    );
  }
}
