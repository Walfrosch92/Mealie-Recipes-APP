import 'package:material_ui/material_ui.dart';

import 'app_accent.dart';

// ---------------------------------------------------------------------------
// Premium-Redesign Design-Tokens.
//
// Warme Food-App-Identität: weiches Off-White / warmes Dunkel statt kühlem
// iOS-Grau, ein Orange-Verlauf als Akzent, große Radien, geschichtete weiche
// Schatten. Die bisherigen Getter-Namen (appBg/appCard/…) bleiben erhalten,
// damit bestehende Screens unverändert weiterlaufen — nur die Werte sind neu.
// ---------------------------------------------------------------------------

class AppTokens {
  // Akzent (Verlauf) — vom Nutzer wählbar, Standard Orange (AppAccent).
  static Color get accent => AppAccent.current.base;
  static Color get accentDeep => AppAccent.current.deep;
  static Color get accentLight => AppAccent.current.light;
  static LinearGradient get accentGradient => AppAccent.current.gradient;
  static Color get accentGlow => AppAccent.current.glow;

  // Radien — die einzige Skala der App (Pillen/Kreise: 999).
  //   rXs  Chips, Badges, kleine Kacheln, Eingabefelder in Zeilen
  //   rSm  Felder, Buttons, kleine Karten
  //   rMd  Karten, Dialog-Elemente
  //   rLg  große Karten, Listen-Container
  //   rXl  Sheets, Hero-Flächen
  static const rXs = 10.0;
  static const rSm = 14.0;
  static const rMd = 18.0;
  static const rLg = 22.0;
  static const rXl = 26.0;

  // Schriftgrößen — nur ganze Stufen, keine halben Pixel:
  //   10 · 11 · 12 · 13 · 14 · 15 · 16 · 17 · 18 · 20 · 22 · 24 · 26 · 30 · 34
  // (Fließtext 14–16, Nebentext 12–13, Etiketten 10–11, Titel ab 17.)

  /// Seitenrand links/rechts für scrollende Seiteninhalte.
  static const pageMargin = 16.0;

  // Spacing-Skala
  static const s1 = 4.0;
  static const s2 = 8.0;
  static const s3 = 12.0;
  static const s4 = 16.0;
  static const s5 = 24.0;
  static const s6 = 32.0;

  // Bewertungssterne — überall dieselbe Farbe (Liste, Detail, Editor).
  static Color get star => accent;

  /// Fehler-/Warntext und Löschen-Symbole: überall dasselbe kräftige Rot
  /// (die Theme-Fehlerfarbe ist im Dunkelmodus ein blasses Rosa).
  static const danger = Colors.red;

  /// Status „erledigt / verbunden / gültig" — ein Grün für die ganze App.
  static const success = Color(0xFF34B55F);
  static const successLight = Color(0xFF2ECC71);

  // Wisch-Aktionen (Slidable) — in allen Listen dieselben Farben:
  // Bearbeiten/Umbenennen neutral, Zweitaktion (Verschieben, Zusammenführen)
  // im Akzent, Löschen rot.
  static const swipeEdit = Color(0xFF8E8E93);
  static Color get swipeSecondary => accentDeep;
  static const swipeDelete = Colors.red;

  /// Breite des Aktionsbereichs: gleich breite Knöpfe, egal wie viele.
  static double swipeExtent(int actions) =>
      (0.25 * actions).clamp(0.25, 0.75).toDouble();

  /// Knopf für endgültige Aktionen (Löschen, Zusammenführen) in Dialogen:
  /// immer kräftiges Rot mit weißer Schrift, auch im Dunkelmodus (die
  /// Theme-Fehlerfarbe wäre dort ein blasses Rosa).
  static final dangerButton = FilledButton.styleFrom(
      backgroundColor: Colors.red, foregroundColor: Colors.white);
}

extension AppColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  // ── Flächen ──────────────────────────────────────────────────────────────
  Color get appBg => isDark ? const Color(0xFF0E0C0A) : const Color(0xFFF6F3EE);

  Color get appCard => isDark ? const Color(0xFF1A1714) : Colors.white;

  Color get appSurface2 =>
      isDark ? const Color(0xFF231F1B) : const Color(0xFFEFEAE2);

  Color get appSeparator =>
      isDark ? const Color(0xFF2A2521) : const Color(0xFFECE6DD);

  // ── Text ─────────────────────────────────────────────────────────────────
  Color get appFg => isDark ? const Color(0xFFF5F1EA) : const Color(0xFF15110C);

  Color get appFgSub =>
      isDark ? const Color(0xFFB6AB9C) : const Color(0xFF6B6258);

  Color get appFgTertiary =>
      isDark ? const Color(0xFF7D7468) : const Color(0xFFA39A8E);

  // ── Akzent ─────────────────────────────────────────────────────────────────
  Color get appAccent => AppTokens.accent;
  Color get appAccentDeep => AppTokens.accentDeep;
  Gradient get appAccentGradient => AppTokens.accentGradient;

  // ── Schatten (weich, geschichtet) ──────────────────────────────────────────
  List<BoxShadow> get appShadowSm => isDark
      ? const [
          BoxShadow(
              color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 4)),
        ]
      : const [
          BoxShadow(
              color: Color(0x0D281C0C), blurRadius: 2, offset: Offset(0, 1)),
          BoxShadow(
              color: Color(0x10281C0C), blurRadius: 12, offset: Offset(0, 4)),
        ];

  List<BoxShadow> get appShadowMd => isDark
      ? const [
          BoxShadow(
              color: Color(0x4D000000), blurRadius: 28, offset: Offset(0, 12)),
        ]
      : const [
          BoxShadow(
              color: Color(0x14281C0C), blurRadius: 16, offset: Offset(0, 6)),
          BoxShadow(
              color: Color(0x1A281C0C), blurRadius: 40, offset: Offset(0, 18)),
        ];

  /// Glühender Schatten für den primären Verlaufs-Akzent (CTAs, Counts).
  List<BoxShadow> get appAccentGlow => [
        BoxShadow(
            color: AppTokens.accentGlow.withAlpha(0x59),
            blurRadius: 24,
            offset: Offset(0, 10)),
      ];
}
