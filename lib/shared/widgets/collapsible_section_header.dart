import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Abschnittskopf mit Anzahl für Listen mit „Vorhanden“-Abschnitt
/// (Lebensmittel, Utensilien). [collapsed] `null` = nicht einklappbar,
/// [onTap] `null` = gerade nicht umschaltbar (z. B. während der Suche).
class CollapsibleSectionHeader extends StatelessWidget {
  final String title;
  final int count;
  final bool? collapsed;
  final VoidCallback? onTap;
  const CollapsibleSectionHeader(
      {super.key,
      required this.title,
      required this.count,
      this.collapsed,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.fromLTRB(4, 6, 4, 10),
      child: Row(
        children: [
          Flexible(
            child: Text(title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    color: context.appFg,
                    fontSize: 15,
                    fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppTokens.accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppTokens.rXs),
            ),
            child: Text('$count',
                style: const TextStyle(
                    color: AppTokens.accentDeep,
                    fontSize: 12,
                    fontWeight: FontWeight.w700)),
          ),
          const Spacer(),
          if (collapsed != null)
            AnimatedRotation(
              turns: collapsed! ? -0.25 : 0,
              duration: const Duration(milliseconds: 180),
              child: Icon(Icons.expand_more_rounded,
                  color:
                      onTap == null ? context.appFgTertiary : context.appFgSub),
            ),
        ],
      ),
    );
    if (collapsed == null) return row;
    return Semantics(
      button: true,
      expanded: !collapsed!,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.rXs),
        onTap: onTap,
        child: row,
      ),
    );
  }
}
