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

  static const double _primarySize = 15;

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
            constraints: const BoxConstraints(minHeight: 72),
            alignment: Alignment.center,
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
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
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          text,
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: displayStyle(
                            size: _primarySize,
                            color: fg,
                            height: 1.2,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle!,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: displayStyle(
                              size: _primarySize * 0.7,
                              color: fg,
                              height: 1.15,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (state == WordVisual.matched)
                  const Positioned(
                    top: 0,
                    right: 0,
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
