import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

/// Wählbare Akzentfarbe der App (Einstellungen → Personalisierung). Orange ist
/// der Standard. [AppTokens] liest immer [current]; nach einem Wechsel müssen
/// alle Widgets neu gebaut werden (siehe [apply]).
///
/// Nur feste Vorgaben statt freier Farbwahl: `base` und `deep` tragen weiße
/// Schrift und sind als Textfarbe auf hellem wie dunklem Grund lesbar.
class AppAccent {
  const AppAccent._(this.id,
      {required this.light, required this.base, required this.deep});

  /// Gespeicherter Wert der Einstellung.
  final String id;
  final Color light;
  final Color base;
  final Color deep;

  static const orange = AppAccent._('orange',
      light: Color(0xFFFFB23E),
      base: Color(0xFFFF8A00),
      deep: Color(0xFFFF6A00));
  static const red = AppAccent._('red',
      light: Color(0xFFEF9599),
      base: Color(0xFFE65B61),
      deep: Color(0xFFE0323B));
  static const pink = AppAccent._('pink',
      light: Color(0xFFEE90BF),
      base: Color(0xFFE5519B),
      deep: Color(0xFFDF2682));
  static const purple = AppAccent._('purple',
      light: Color(0xFFBE9FF3),
      base: Color(0xFF9E70ED),
      deep: Color(0xFF8D58EA));
  static const blue = AppAccent._('blue',
      light: Color(0xFF83AFF3),
      base: Color(0xFF4588ED),
      deep: Color(0xFF2372E9));
  static const teal = AppAccent._('teal',
      light: Color(0xFF1CC1B9),
      base: Color(0xFF169992),
      deep: Color(0xFF138580));
  static const green = AppAccent._('green',
      light: Color(0xFF39C66A),
      base: Color(0xFF2D9D54),
      deep: Color(0xFF278849));
  static const graphite = AppAccent._('graphite',
      light: Color(0xFFA4AFBD),
      base: Color(0xFF7B8BA0),
      deep: Color(0xFF687990));

  static const values = [
    orange,
    red,
    pink,
    purple,
    blue,
    teal,
    green,
    graphite,
  ];

  static AppAccent _current = orange;
  static AppAccent get current => _current;

  static AppAccent byId(String? id) =>
      values.firstWhere((a) => a.id == id, orElse: () => orange);

  /// Vor dem ersten Build (App-Start), ohne Neuaufbau.
  static void init(String? id) => _current = byId(id);

  /// Akzent wechseln und alles unter [root] neu bauen. Die Farben hängen an
  /// keinem InheritedWidget, deshalb jedes Element einzeln; Zustand,
  /// Navigation und Scrollpositionen bleiben erhalten.
  static void apply(String? id, BuildContext root) {
    final next = byId(id);
    if (next.id == _current.id) return;
    _current = next;
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    rebuild(root as Element);
  }

  LinearGradient get gradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [light, base, deep],
        stops: const [0.0, 0.45, 1.0],
      );

  /// Bei Orange (Standard) die bisherige Sonderfarbe [orangeColor] behalten,
  /// sonst den Akzent — damit sich mit Orange nichts sichtbar ändert.
  Color keepOrange(Color orangeColor) => id == orange.id ? orangeColor : base;

  /// Farbe der Leucht-Schatten unter Akzent-Flächen.
  Color get glow => id == orange.id ? const Color(0xFFFF7800) : base;

  /// Pastell-Kacheln der Startseite.
  List<Color> get tileGradient => id == orange.id
      ? const [Color(0xFFFFE2BC), Color(0xFFFFC074)]
      : [
          Color.lerp(light, Colors.white, 0.7)!,
          Color.lerp(light, Colors.white, 0.3)!,
        ];
  Color get tileIcon => id == orange.id
      ? const Color(0xFF8A4B00)
      : Color.lerp(deep, Colors.black, 0.35)!;

  /// Titelbild-Ersatz für Rezepte ohne Foto.
  List<Color> get placeholderGradient => id == orange.id
      ? const [Color(0xFFE8B06A), Color(0xFFC2693A)]
      : [light, Color.lerp(deep, Colors.black, 0.15)!];
}
