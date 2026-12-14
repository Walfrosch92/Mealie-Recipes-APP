import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_colors.dart';
import 'tap_surface.dart';

// ---------------------------------------------------------------------------
// Farbiger Balken (Ziehgriff, Titel, Anzahl, Pfeil) für die „Vorhanden“-
// Abschnitte bei Lebensmitteln und Utensilien — optisch den Kategorie-
// Balken der Einkaufsliste nachempfunden (_CategorySection dort bleibt
// bewusst unangetastet). Die Farbe kommt vom Aufrufer.
// ---------------------------------------------------------------------------

class CategoryHeaderChip extends StatelessWidget {
  final String title;
  final int count;
  final Color color;
  final bool isCollapsed;
  final VoidCallback? onTap;

  /// Index in der umgebenden ReorderableListView; `null` = nicht ziehbar.
  final int? dragIndex;

  /// Außenabstand; die Einkaufsliste rückt 14 px ein, Listen mit eigenem
  /// Seitenrand brauchen keinen.
  final EdgeInsetsGeometry margin;

  const CategoryHeaderChip({
    super.key,
    required this.title,
    required this.count,
    required this.color,
    required this.isCollapsed,
    this.onTap,
    this.dragIndex,
    this.margin = const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
  });

  static double _brightness(Color c) => 0.299 * c.r + 0.587 * c.g + 0.114 * c.b;

  @override
  Widget build(BuildContext context) {
    final textColor = _brightness(color) < 0.5 ? Colors.white : Colors.black87;
    final chip = TapSurface(
      onTap: onTap,
      color: color,
      borderRadius: BorderRadius.circular(AppTokens.rSm),
      boxShadow: [
        BoxShadow(
            color: color.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4)),
      ],
      margin: margin,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      height: 50,
      child: Row(
        children: [
          if (dragIndex != null) ...[
            Icon(Icons.drag_indicator,
                color: textColor.withValues(alpha: 0.7), size: 18),
            const SizedBox(width: 4),
          ],
          Expanded(
            child: Text(title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    color: textColor,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    fontSize: 16)),
          ),
          if (count > 0)
            Container(
              constraints: const BoxConstraints(minWidth: 24),
              height: 24,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              margin: const EdgeInsets.only(right: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: textColor.withValues(alpha: 0.15),
              ),
              child: Center(
                child: Text('$count',
                    style: TextStyle(
                        color: textColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold)),
              ),
            ),
          if (onTap != null)
            Icon(
              isCollapsed
                  ? Icons.keyboard_arrow_down_rounded
                  : Icons.keyboard_arrow_up_rounded,
              color: textColor.withValues(alpha: 0.8),
              size: 20,
            ),
        ],
      ),
    );
    if (dragIndex == null) return chip;
    // Langes Drücken startet das Ziehen (wie in der Einkaufsliste).
    return ReorderableDelayedDragStartListener(index: dragIndex!, child: chip);
  }
}

// ---------------------------------------------------------------------------
// „Vorhanden“ / „Weitere“ — gemeinsame Logik für Lebensmittel und Utensilien
// (die einzigen Stellen, an denen Mealie „vorhanden“ kennt).
// ---------------------------------------------------------------------------

enum OnHandSection { onHand, rest }

/// Feste App-Farben (Mealie hat für diese Abschnitte keine Bezeichnung):
/// Vorhanden = Erfolgsgrün, Weitere = Mealies Standardfarbe neuer
/// Bezeichnungen (#959595).
Color onHandSectionColor(OnHandSection s) =>
    s == OnHandSection.onHand ? AppTokens.success : const Color(0xFF959595);

/// Reihenfolge + Einklapp-Zustand der beiden Abschnitte, pro Screen
/// ([prefix], z. B. „foods“/„tools“) lokal gemerkt.
class OnHandSectionState {
  final String prefix;
  bool onHandFirst = true;
  bool onHandCollapsed = false;
  bool restCollapsed = false;

  OnHandSectionState(this.prefix);

  String get _order => '${prefix}_on_hand_first';
  String get _onHand => '${prefix}_on_hand_collapsed';
  String get _rest => '${prefix}_rest_collapsed';

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      onHandFirst = p.getBool(_order) ?? true;
      onHandCollapsed = p.getBool(_onHand) ?? false;
      restCollapsed = p.getBool(_rest) ?? false;
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(_order, onHandFirst);
      await p.setBool(_onHand, onHandCollapsed);
      await p.setBool(_rest, restCollapsed);
    } catch (_) {}
  }

  bool isCollapsed(OnHandSection s) =>
      s == OnHandSection.onHand ? onHandCollapsed : restCollapsed;

  void toggle(OnHandSection s) {
    if (s == OnHandSection.onHand) {
      onHandCollapsed = !onHandCollapsed;
    } else {
      restCollapsed = !restCollapsed;
    }
    _save();
  }

  void swap() {
    onHandFirst = !onHandFirst;
    _save();
  }

  /// Zeilen für die Liste: [OnHandSection] = Balken, sonst Eintrag. Ohne
  /// vorhandene Einträge keine Balken (einfache Liste wie bisher).
  /// [searching]: die Suche zeigt Treffer auch in eingeklappten Abschnitten.
  List<Object> rows<T extends Object>(
      List<T> onHand, List<T> rest, bool searching) {
    if (onHand.isEmpty) return [...rest];
    List<Object> part(OnHandSection s, List<T> items) => [
          if (items.isNotEmpty || s == OnHandSection.onHand) s,
          if (searching || !isCollapsed(s)) ...items,
        ];
    final a = part(OnHandSection.onHand, onHand);
    final b = part(OnHandSection.rest, rest);
    return onHandFirst ? [...a, ...b] : [...b, ...a];
  }

  /// Nach dem Ziehen eines Balkens ([oldIndex] → [newIndex], bereits
  /// korrigiert wie `onReorderItem`): über den anderen Balken hinaus
  /// gezogen → Reihenfolge tauschen. Gibt `true` zurück, wenn getauscht.
  bool handleReorder(List<Object> rows, int oldIndex, int newIndex) {
    final moved = rows[oldIndex];
    if (moved is! OnHandSection) return false;
    final other = rows.indexWhere((r) => r is OnHandSection && r != moved);
    if (other < 0) return false;
    final swapped = oldIndex < other ? newIndex >= other : newIndex <= other;
    if (swapped) swap();
    return swapped;
  }
}
