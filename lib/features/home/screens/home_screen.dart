import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import '../../../core/desktop/desktop_sidebar.dart';
import '../../../core/desktop/sidebar_pins.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/mealie_version.dart';
import 'package:go_router/go_router.dart';
import 'package:mealie_recipes/l10n/app_localizations.dart';
import '../../settings/services/shopping_reminder_location_service.dart';
import '../../timer/services/notification_service.dart';

import '../../../core/api/api_service.dart';
import '../../../core/models/app_settings.dart';
import '../../../core/models/recipe_detail.dart';
import '../../../core/models/mealplan_entry.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/utils/platform_features.dart';
import '../../../features/cooking_mode/widgets/cooking_mode_fab.dart';
import '../../../features/mealplan/providers/mealplan_provider.dart';
import '../../../features/recipe_send/services/recipe_send_service.dart';
import '../../../features/recipes/providers/recipes_provider.dart';
import '../../../features/shopping_list/providers/shopping_list_provider.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/widgets/apple_icon.dart';
import '../../../shared/widgets/animations.dart';
import '../../../shared/widgets/liquid_glass.dart';
import '../../../shared/widgets/recipe_image.dart';
import '../../shopping_list/providers/shopping_lists_provider.dart';
import '../../../core/providers/permissions_provider.dart';
import '../../whats_new/whats_new.dart';
import '../../cooking_mode/providers/cooking_session_provider.dart';
import '../../recipe_match/providers/recipe_match_provider.dart';
import '../../webapp_tools/screens/update_screen.dart';
import '../../webapp_tools/services/app_updater.dart';
import '../../../core/utils/meal_types.dart';
import '../../../shared/theme/app_accent.dart';

/// Ein „Heute kochen"-Eintrag: das Rezept + ein Pillen-Label (geplante
/// Mahlzeit-Art bzw. „Vorschlag"). [session] = im Kochmodus angefangen →
/// die Karte zeigt den Fortschritt und führt direkt dorthin zurück.
class _Featured {
  final RecipeDetail recipe;
  final String label;
  final CookingSession? session;
  const _Featured(this.recipe, this.label, [this.session]);
}

/// Entfernt ein führendes Emoji/Symbol (+ Leerzeichen) aus Labels wie
/// "🥗 Resteverwertung" → "Resteverwertung". Die Quell-Strings behalten ihr
/// Emoji (andere Screens nutzen sie so); im Premium-Home zeigen wir echte
/// Icons, daher hier ohne Emoji.
String _clean(String s) =>
    s.replaceFirst(RegExp(r'^[^\p{L}\p{N}]+', unicode: true), '').trim();

TextStyle _greetStyle(BuildContext context) => TextStyle(
      fontFamily: 'PlusJakartaSans',
      color: context.appFg,
      fontSize: 26,
      height: 1.14,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
    );

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final recipesAsync = ref.watch(recipesProvider);
    final shoppingAsync = ref.watch(shoppingListProvider);
    final user = ref.watch(currentUserProvider);
    final settings = ref.watch(settingsProvider).valueOrNull;
    // Eager-Start des SendTo-mDNS-Stacks (siehe alter Kommentar): aktiv halten.
    ref.watch(recipeSendProvider);

    final recipes = recipesAsync.valueOrNull ?? const <RecipeDetail>[];
    final recipeCount = recipesAsync.valueOrNull?.length;
    final shoppingCount =
        shoppingAsync.valueOrNull?.where((i) => !i.checked).length;

    final name = (user?['fullName'] as String?)?.trim().isNotEmpty == true
        ? (user!['fullName'] as String).trim()
        : (user?['username'] as String?)?.trim() ?? '';
    final welcome = name.isEmpty ? l.homeWelcome : l.homeWelcomeNamed(name);

    // „Heute kochen": die heute laut Mealplan geplanten Rezepte; ist nichts
    // geplant, ein deterministisches „Rezept des Tages".
    final mealplan = ref.watch(mealplanProvider).valueOrNull ?? const {};
    final todaysEntries = mealplan[startOfDay(DateTime.now())] ?? const [];
    final featured = _withSessions(_buildFeatured(recipes, todaysEntries, l),
        ref.watch(cookingSessionsProvider), l);

    return Scaffold(
      backgroundColor: context.appBg,
      extendBody: true,
      // GlassTabBar liegt jetzt fix in der _TabShell (app.dart) — so bleibt
      // sie von Seiten-Übergängen unberührt. Die Padding-Konvention
      // (GlassTabBar.heightOf(context) + …) bleibt unverändert gültig.
      body: WithCookingModeFAB(
        fullWidth: true,
        bottomInset: GlassTabBar.heightOf(context) + 24,
        child: SafeArea(
          bottom: false,
          child: ListView(
            // SafeArea hier ist bottom:false → der System-Inset (Gesten-Pille /
            // 3-Button-Leiste) wird NICHT konsumiert und muss additiv ins
            // Bottom-Padding, sonst verdeckt die schwebende GlassTabBar auf
            // Geräten mit fester Buttonleiste das Listen-Ende.
            padding: EdgeInsets.fromLTRB(
                18,
                8,
                18,
                GlassTabBar.heightOf(context) +
                    44 +
                    MediaQuery.paddingOf(context).bottom),
            children: [
              // „Was ist neu" einmal pro Start, solange für diesen Build
              // nicht abbestellt (unsichtbar, löst nur den Dialog aus).
              const _WhatsNewTrigger(),
              // Desktop: wartendes Update installieren / automatisch prüfen.
              if (PlatformFeatures.webAppTools) const DesktopUpdateTrigger(),
              const _ShoppingReminderHealthCheck(),
              // ── Begrüßung (oben mittig, zweizeilig) ───────────────────
              FadeSlideIn(
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: name.isEmpty
                        ? Text(
                            welcome,
                            textAlign: TextAlign.center,
                            style: _greetStyle(context),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                l.homeWelcomeName(name),
                                textAlign: TextAlign.center,
                                style: _greetStyle(context),
                              ),
                              Text(
                                l.homeWelcomeApp,
                                textAlign: TextAlign.center,
                                style: _greetStyle(context),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // ── Globale Suche (Rezepte, Inhalte UND App-Funktionen) ──
              const _HomeSearchField(),
              const SizedBox(height: 22),

              // ── Heute kochen (Hero-Karussell) ─────────────────────────
              if (featured.isNotEmpty) ...[
                _SectionHeader(title: l.homeCookToday),
                const SizedBox(height: 10),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 60),
                  child: _HeroCarousel(
                    items: featured,
                    baseUrl: settings?.serverUrl ?? '',
                    token: settings?.apiToken ?? '',
                    onOpen: (f) => context.push(f.session != null
                        ? '/cooking/${f.session!.slug}'
                        : '/recipes/${f.recipe.id}'),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // ── Schnellzugriff (per Drag umsortierbar, persistent) ───
              _SectionHeader(title: l.homeQuickAccess),
              const SizedBox(height: 10),
              _buildQuickAccess(
                context,
                ref,
                l,
                settings,
                recipeCount: recipeCount,
                shoppingCount: shoppingCount,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAccess(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l,
    AppSettings? settings, {
    int? recipeCount,
    int? shoppingCount,
  }) {
    // Angepinnte Kacheln aus dem Gesamt-Katalog + immer „Weiteres".
    final perms = ref.watch(userPermissionsProvider);
    final v330 = ref.watch(mealie330Provider);
    final homeKeys = effectiveHomeTiles(settings,
        allowed: (k) => tileAllowed(k, perms, mealie330: v330));
    final catalog = _allTiles(context, l,
        v330: v330,
        perms: perms,
        updateCount: _pendingUpdates(ref),
        matchCount: ref.watch(recipeMatchProvider.select((s) => s.tray.length)),
        recipeCount: recipeCount,
        shoppingCount: shoppingCount,
        // Kachel heißt wie die aktive Liste („Liste 1").
        shoppingTitle: ref.watch(activeShoppingListNameProvider));
    final items = <_QuickItem>[
      for (final k in homeKeys) ...catalog.where((q) => q.key == k),
      // Update-Kachel nicht angepinnt → Hinweis-„1" auf „Weiteres".
      _moreTile(context, l,
          count: homeKeys.contains('updates') ? null : _pendingUpdates(ref)),
    ];

    // Alle Kacheln sind gleich groß und frei umsortierbar.
    // Nach gespeicherter Reihenfolge sortieren; neue Keys hinten anhängen.
    final byKey = {for (final q in items) q.key: q};
    final ordered = <_QuickItem>[];
    for (final k in settings?.quickAccessOrder ?? const <String>[]) {
      final it = byKey.remove(k);
      if (it != null) ordered.add(it);
    }
    ordered.addAll(items.where((q) => byKey.containsKey(q.key)));

    void reorder(int from, int to) {
      if (from == to) return;
      HapticFeedback.mediumImpact();
      final keys = ordered.map((e) => e.key).toList();
      final moved = keys.removeAt(from);
      keys.insert(to, moved);
      final s = settings ?? const AppSettings();
      ref
          .read(settingsProvider.notifier)
          .save(s.copyWith(quickAccessOrder: keys));
    }

    // Grid aus gleich großen Kacheln (per Long-Press umsortierbar) —
    // 2 Spalten, auf großer Anzeige (Windows/macOS) 3–4.
    return _tileGrid(
      LargeScreen.tileColumns(context),
      ordered.length,
      (i) => _DraggableTile(index: i, item: ordered[i], onReorder: reorder),
    );
  }

  /// Baut die „Heute kochen"-Liste: heute geplante Rezepte (in Mahlzeiten-
  /// Reihenfolge), aufgelöst auf das volle RecipeDetail aus [recipes]. Ist
  /// nichts geplant (oder nichts auflösbar), genau ein deterministisches
  /// „Rezept des Tages".
  /// Laufende Kochsitzungen: passende Einträge bekommen ihren Fortschritt,
  /// angefangene Rezepte, die heute nicht dran sind, kommen vorne dazu
  /// („Weiterkochen").
  List<_Featured> _withSessions(List<_Featured> featured,
      List<CookingSession> sessions, AppLocalizations l) {
    if (sessions.isEmpty) return featured;
    final byRecipe = {for (final s in sessions) s.recipe.id: s};
    final shown = {for (final f in featured) f.recipe.id};
    return [
      for (final s in sessions)
        if (!shown.contains(s.recipe.id))
          _Featured(s.recipe, l.homeContinueCooking, s),
      for (final f in featured)
        _Featured(f.recipe, f.label, byRecipe[f.recipe.id]),
    ];
  }

  List<_Featured> _buildFeatured(
    List<RecipeDetail> recipes,
    List<MealplanEntry> todaysEntries,
    AppLocalizations l,
  ) {
    if (recipes.isEmpty) return const [];
    final byId = {for (final r in recipes) r.id: r};

    // Mahlzeiten-Reihenfolge für ein sinnvolles Durchrotieren.
    int order(String t) => mealTypeOrder(t);
    final planned = todaysEntries
        .where((e) => (e.recipe?.id ?? '').isNotEmpty)
        .toList()
      ..sort((a, b) => order(a.entryType).compareTo(order(b.entryType)));

    final result = <_Featured>[];
    final seen = <String>{};
    for (final e in planned) {
      final rd = byId[e.recipe!.id];
      if (rd == null || !seen.add(rd.id)) continue;
      result.add(_Featured(rd, _slotLabel(e.entryType, l)));
    }
    if (result.isNotEmpty) return result;

    // Nichts geplant → Rezept des Tages (stabil pro Kalendertag).
    // Deterministisch über einen Hash aus Tag + Rezept-ID statt als Index
    // in die Liste (`daySeed % length`): der Index sprang auf ein anderes
    // Rezept, sobald sich Reihenfolge oder Länge der Liste änderte —
    // z. B. während des inkrementellen Ladens direkt nach dem App-Start.
    // So gewinnt unabhängig davon immer dasselbe Rezept des Tages.
    final now = DateTime.now();
    final daySeed = now.year * 1000 + _dayOfYear(now);
    var pick = recipes.first;
    var best = 0x7FFFFFFF;
    for (final r in recipes) {
      final h = _fnv1a('$daySeed:${r.id}');
      if (h < best || (h == best && r.id.compareTo(pick.id) < 0)) {
        best = h;
        pick = r;
      }
    }
    return [_Featured(pick, l.homeSuggestion)];
  }

  // FNV-1a (32 Bit) — bewusst selbst implementiert statt hashCode/Object.hash,
  // damit der Tagesvorschlag auch über App-Neustarts hinweg identisch bleibt
  // (Dart-hashCodes sind nicht über Läufe hinweg garantiert stabil).
  int _fnv1a(String s) {
    var h = 0x811C9DC5;
    for (final c in s.codeUnits) {
      h ^= c;
      h = (h * 0x01000193) & 0x7FFFFFFF;
    }
    return h;
  }

  // Alle Mealie-Mahlzeitentypen; unbekannter Typ → „Geplant".
  String _slotLabel(String entryType, AppLocalizations l) =>
      kMealTypes.contains(entryType.toLowerCase())
          ? mealTypeLabel(entryType, l)
          : l.homePlanned;

  // In UTC — lokal verschob die Sommerzeit den Tageswechsel um eine Stunde.
  int _dayOfYear(DateTime d) => DateTime.utc(d.year, d.month, d.day)
      .difference(DateTime.utc(d.year, 1, 1))
      .inDays;
}

// ---------------------------------------------------------------------------
// Hero-Karussell — rotiert durch die heute geplanten Rezepte (auto + Swipe)
// ---------------------------------------------------------------------------

class _HeroCarousel extends StatefulWidget {
  final List<_Featured> items;
  final String baseUrl;
  final String token;
  final void Function(_Featured) onOpen;

  const _HeroCarousel({
    required this.items,
    required this.baseUrl,
    required this.token,
    required this.onOpen,
  });

  @override
  State<_HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<_HeroCarousel> {
  final _controller = PageController();
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAuto();
  }

  @override
  void didUpdateWidget(_HeroCarousel old) {
    super.didUpdateWidget(old);
    if (widget.items.length != old.items.length) {
      if (_index >= widget.items.length) _index = 0;
      _startAuto();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  // Auto-Rotation alle 6 s (nur bei mehreren Rezepten). Wird nach jedem
  // Seitenwechsel — auch manuellem Swipe — neu armiert.
  void _startAuto() {
    _timer?.cancel();
    if (widget.items.length <= 1) return;
    _timer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!mounted || !_controller.hasClients) return;
      final next = (_index + 1) % widget.items.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: LargeScreen.heroHeight(context, 196),
          child: PageView.builder(
            controller: _controller,
            itemCount: items.length,
            onPageChanged: (i) {
              setState(() => _index = i);
              _startAuto();
            },
            itemBuilder: (_, i) {
              final f = items[i];
              return _HeroCard(
                recipe: f.recipe,
                label: f.label,
                session: f.session,
                baseUrl: widget.baseUrl,
                token: widget.token,
                onTap: () => widget.onOpen(f),
              );
            },
          ),
        ),
        if (items.length > 1) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(items.length, (i) {
              final active = i == _index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: active ? 20 : 7,
                height: 7,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  gradient: active ? AppTokens.accentGradient : null,
                  color: active ? null : context.appSeparator,
                ),
              );
            }),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Hero („Heute kochen") — großes Foto + Scrim + Titel/Meta drauf
// ---------------------------------------------------------------------------

class _HeroCard extends StatelessWidget {
  final RecipeDetail recipe;
  final String label;
  final CookingSession? session;
  final String baseUrl;
  final String token;
  final VoidCallback onTap;

  const _HeroCard({
    required this.recipe,
    required this.label,
    required this.baseUrl,
    required this.token,
    required this.onTap,
    this.session,
  });

  String get _imageUrl =>
      '$baseUrl/api/media/recipes/${recipe.id}/images/original.webp';

  @override
  Widget build(BuildContext context) {
    return BounceTap(
      onTap: onTap,
      scale: 0.97,
      child: Container(
        height: LargeScreen.heroHeight(context, 196),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTokens.rLg),
          boxShadow: context.appShadowMd,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTokens.rLg),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Hero(
                tag: 'recipe-image-${recipe.id}',
                child: RecipeImage(
                  recipeId: recipe.id,
                  imageUrl: _imageUrl,
                  placeholder: (_) => _gradPlaceholder(),
                ),
              ),
              // Scrim unten für Lesbarkeit
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x00000000),
                      Color(0x00000000),
                      Color(0xB8000000),
                    ],
                    stops: [0.0, 0.42, 1.0],
                  ),
                ),
              ),
              // Label-Pille (Glas)
              Positioned(
                top: 14,
                left: 14,
                child: LiquidGlass(
                  borderRadius: BorderRadius.circular(999),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: context.isDark ? Colors.white : context.appFg,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              // „Kochen"-Knopf
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppTokens.accentGradient,
                    boxShadow: context.appAccentGlow,
                  ),
                  child: Icon(
                      session != null
                          ? Icons.skip_next_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 24),
                ),
              ),
              // Titel + Meta
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      recipe.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        color: Colors.white,
                        fontSize: LargeScreen.isWide(context) ? 28 : 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                        shadows: const [
                          Shadow(color: Color(0x66000000), blurRadius: 8)
                        ],
                      ),
                    ),
                    const SizedBox(height: 7),
                    if (session != null)
                      _CookingProgress(session: session!)
                    else
                      _HeroMeta(recipe: recipe),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _gradPlaceholder() => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppAccent.current.placeholderGradient,
          ),
        ),
        child: const Center(
          child:
              Icon(Icons.restaurant_rounded, color: Colors.white54, size: 44),
        ),
      );
}

/// Fortschritt einer angefangenen Kochsitzung auf der Hero-Karte:
/// „Schritt 3 von 7 · weiter" + dünner Balken über alle Seiten.
class _CookingProgress extends StatelessWidget {
  final CookingSession session;
  const _CookingProgress({required this.session});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final page = session.currentInstructionIndex;
    final steps = session.recipe.recipeInstructions.length;
    final step = page - session.firstStepPage + 1;
    final String text;
    if (page < session.firstStepPage || steps == 0) {
      text = l.homeCookingPrep;
    } else if (step > steps) {
      text = l.homeCookingAlmostDone;
    } else {
      text = l.homeCookingStep(step, steps);
    }
    final progress = session.pageCount <= 1
        ? 0.0
        : (page / (session.pageCount - 1)).clamp(0.0, 1.0);
    const white = Colors.white;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$text · ${l.homeCookingContinue}',
            style: const TextStyle(
                color: white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                shadows: [Shadow(color: Color(0x66000000), blurRadius: 6)])),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 5,
            backgroundColor: white.withValues(alpha: 0.3),
            valueColor: AlwaysStoppedAnimation(AppTokens.accentLight),
          ),
        ),
      ],
    );
  }
}

class _HeroMeta extends StatelessWidget {
  final RecipeDetail recipe;
  const _HeroMeta({required this.recipe});

  String _fmt(int min) {
    if (min < 60) return '$min min';
    final h = min ~/ 60;
    final m = min % 60;
    return m == 0 ? '${h}h' : '${h}h ${m}min';
  }

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    final t = recipe.totalTime ?? recipe.prepTime ?? recipe.cookTime;
    if ((t ?? 0) > 0) {
      items.add(_item(Icons.schedule_rounded, _fmt(t!)));
    }
    if ((recipe.recipeYield ?? '').trim().isNotEmpty) {
      items.add(_item(Icons.restaurant_rounded, recipe.recipeYield!.trim()));
    }
    if ((recipe.rating ?? 0) > 0) {
      items.add(_item(Icons.star_rounded, recipe.rating!.toStringAsFixed(1)));
    }
    if (items.isEmpty) return const SizedBox.shrink();
    return Wrap(spacing: 16, runSpacing: 4, children: items);
  }

  Widget _item(IconData icon, String label) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Colors.white),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
        ],
      );
}

// ---------------------------------------------------------------------------
// Quick-Access-Kacheln
// ---------------------------------------------------------------------------

enum _TileColor { accent, green, blue, purple }

extension on _TileColor {
  List<Color> get grad {
    switch (this) {
      case _TileColor.accent:
        return AppAccent.current.tileGradient;
      case _TileColor.green:
        return const [Color(0xFFCFEFD6), Color(0xFF94D9A6)];
      case _TileColor.blue:
        return const [Color(0xFFCFE3FF), Color(0xFF8FBDF6)];
      case _TileColor.purple:
        return const [Color(0xFFE8D6FF), Color(0xFFC29CF0)];
    }
  }

  Color get iconColor {
    switch (this) {
      case _TileColor.accent:
        return AppAccent.current.tileIcon;
      case _TileColor.green:
        return const Color(0xFF1E6B38);
      case _TileColor.blue:
        return const Color(0xFF1B4F8F);
      case _TileColor.purple:
        return const Color(0xFF5B2A8F);
    }
  }
}

// ---------------------------------------------------------------------------
// Quick-Access: Item-Beschreibung + umsortierbare Kachel
// ---------------------------------------------------------------------------

class _QuickItem {
  final String key;
  final IconData icon;
  final _TileColor color;
  final String label;
  final int? count;
  final VoidCallback onTap;
  const _QuickItem(
      this.key, this.icon, this.color, this.label, this.count, this.onTap);
}

// Gleich große Grid-Kachel (Original-Design)
class _Tile extends StatelessWidget {
  final IconData icon;
  final _TileColor color;
  final String label;
  final int? count;
  final VoidCallback? onTap;

  /// Oben rechts liegt etwas über der Kachel (Pinnadel in „Weiteres") —
  /// die Zahl rückt dann links daneben, statt verdeckt zu werden.
  final bool hasOverlay;

  const _Tile({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
    this.count,
    this.hasOverlay = false,
  });

  @override
  Widget build(BuildContext context) {
    return BounceTap(
      onTap: onTap,
      child: Container(
        // Mindesthöhe statt fester Höhe: lange Namen (pl „Zarządzanie
        // gospodarstwem domowym", de „Haushaltsverwaltung") bekommen eine
        // zweite Zeile statt „…" — die Reihe wächst dann gemeinsam mit
        // (_tileGrid: IntrinsicHeight).
        constraints: const BoxConstraints(minHeight: 104),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: context.appCard,
          borderRadius: BorderRadius.circular(AppTokens.rMd),
          border: Border.all(color: context.appSeparator, width: 1),
          boxShadow: context.appShadowSm,
        ),
        child: Stack(
          // passthrough: die Höhe aus dem Raster (IntrinsicHeight) bis zur
          // Spalte durchreichen — sonst stünde der Name nie unten.
          fit: StackFit.passthrough,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // min: im Raster erzwingt die feste Höhe trotzdem volle
              // Höhe (Symbol oben, Name unten); als Zieh-Vorschau (lose
              // Höhe) nur so hoch wie der Inhalt, mindestens 104.
              // Bewusst kein LayoutBuilder — IntrinsicHeight im Raster
              // fragt die natürliche Höhe ab, das kann er nicht.
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppTokens.rSm),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: color.grad,
                    ),
                  ),
                  child: iconOrApple(icon, color: color.iconColor, size: 23),
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: context.appFg,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.1,
                  ),
                ),
              ],
            ),
            if (count != null && count! > 0)
              Positioned(
                // Pinnadel: 8 vom Rand, 32 breit → endet 40 vom Rand. Die
                // Zahl sitzt 16 vom Rand (1 Rahmen + 15 Innenabstand) →
                // 31 weiter links lässt 7 Luft zur Nadel; gleiche Höhe.
                top: 0,
                right: hasOverlay ? 31 : 0,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 24),
                  height: 24,
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: AppTokens.accentGradient,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [
                      BoxShadow(
                          color: AppTokens.accentGlow.withAlpha(0x59),
                          blurRadius: 8,
                          offset: Offset(0, 3))
                    ],
                  ),
                  child: Text('$count',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Grid-Kachel mit Long-Press-Drag zum Umsortieren
class _DraggableTile extends ConsumerWidget {
  final int index;
  final _QuickItem item;
  final void Function(int from, int to) onReorder;

  /// Zusätzliches Element oben rechts (Pin in „Weiteres").
  final Widget? overlay;
  const _DraggableTile({
    required this.index,
    required this.item,
    required this.onReorder,
    this.overlay,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Desktop mit Seitenleiste: dieselbe Kachel lässt sich auch auf die
    // Seitenleiste ziehen (dort erscheinen währenddessen graue Positionen).
    final toSidebar =
        LargeScreen.isDesktop && DesktopSidebarScope.isActive(context);
    void dragging(bool on) {
      if (toSidebar) ref.read(sidebarDraggingProvider.notifier).state = on;
    }

    final cols = LargeScreen.tileColumns(context);
    final feedbackWidth =
        (MediaQuery.sizeOf(context).width - 36 - 12 * (cols - 1)) / cols;
    final tile = _Tile(
      icon: item.icon,
      color: item.color,
      label: item.label,
      count: item.count,
      onTap: item.onTap,
      hasOverlay: overlay != null,
    );

    return DragTarget<TileDrag>(
      onWillAcceptWithDetails: (d) => d.data.index != index,
      onAcceptWithDetails: (d) => onReorder(d.data.index, index),
      builder: (ctx, candidate, rejected) {
        final hovering = candidate.isNotEmpty;
        return LongPressDraggable<TileDrag>(
          data: TileDrag(index, item.key),
          // Über dem ganzen Fenster zeichnen (auch über der Seitenleiste).
          rootOverlay: true,
          // Mit der Maus soll das Ziehen fast sofort losgehen.
          delay:
              toSidebar ? const Duration(milliseconds: 180) : kLongPressTimeout,
          onDragStarted: () {
            HapticFeedback.mediumImpact();
            dragging(true);
          },
          onDragEnd: (_) => dragging(false),
          onDraggableCanceled: (_, __) => dragging(false),
          onDragCompleted: () => dragging(false),
          feedback: Material(
            color: Colors.transparent,
            child: SizedBox(
              width: toSidebar ? 220 : feedbackWidth,
              child: Transform.scale(scale: 1.04, child: tile),
            ),
          ),
          childWhenDragging: Opacity(opacity: 0.25, child: tile),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTokens.rMd),
              border: Border.all(
                color: hovering ? AppTokens.accent : Colors.transparent,
                width: 2,
              ),
            ),
            // passthrough: die Kachel bekommt die volle Spaltenbreite (ein
            // normaler Stack gibt nur lockere Vorgaben weiter → jede Kachel
            // war nur so breit wie ihr Text). Pin sitzt IN der Kachel.
            child: overlay == null
                ? tile
                : Stack(fit: StackFit.passthrough, children: [
                    tile,
                    Positioned(top: 8, right: 8, child: overlay!),
                  ]),
          ),
        );
      },
    );
  }
}

/// Gleich breite Kachel-Zeilen mit [cols] Spalten (12 pt Abstand); die
/// letzte Zeile wird mit leeren Zellen aufgefüllt.
Widget _tileGrid(int cols, int count, Widget Function(int i) tile) {
  final rows = <Widget>[];
  for (var i = 0; i < count; i += cols) {
    rows.add(IntrinsicHeight(
        child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var c = 0; c < cols; c++) ...[
          if (c > 0) const SizedBox(width: 12),
          Expanded(
            child: i + c < count ? tile(i + c) : const SizedBox.shrink(),
          ),
        ],
      ],
    )));
    if (i + cols < count) rows.add(const SizedBox(height: 12));
  }
  return Column(children: rows);
}

// ---------------------------------------------------------------------------
// Section header
// ---------------------------------------------------------------------------

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Text(
        title,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          color: context.appFg,
          fontSize: 17,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// „Weiteres" (Home-Kachel) — dieselben Kacheln wie auf dem Startbildschirm,
// gesammelt: Resteverwertung, Kochbücher, Utensilien, Kategorien,
// Schlagworte, Lebensmittel, Einheiten, Listenverwaltung. Jede lässt sich
// per Pin zusätzlich auf den Startbildschirm legen.
// ---------------------------------------------------------------------------

/// Gesamt-Katalog ALLER Kacheln (ohne „Weiteres") in Standard-Reihenfolge.
/// Stabile Keys — sie stehen in `homeTiles`, `quickAccessOrder` und
/// `moreTilesOrder`.
/// Darf der Nutzer diese Kachel sehen? Nur Kacheln, deren Funktion Mealie
/// per Recht schützt, werden ausgeblendet — Benutzerverwaltung (Admin/
/// Verwalten/Einladen) und Kategorien/Schlagworte/Lebensmittel (Recht
/// „Organisieren"). Alles andere prüft Mealie nicht → für alle sichtbar.
bool tileAllowed(String key, UserPermissions p, {bool mealie330 = false}) =>
    switch (key) {
      // Jeder sieht die Benutzerverwaltung — normale Benutzer nur das
      // eigene Konto.
      'users' => p.known,
      'households' =>
        p.known && (p.admin || p.canManageHousehold || p.canManage),
      'categories' || 'tags' || 'foods' => p.mayOrganize,
      // Ab Mealie 3.30 verlangt der Server auch hierfür „Organisieren“ …
      'units' ||
      'tools' ||
      'labels' ||
      'recipeactions' =>
        !mealie330 || p.mayOrganize,
      // … und für Webhooks/Benachrichtigungen „Haushalt verwalten“ (auch
      // schon zum Ansehen).
      // Webapp zeigt Webhooks/Benachrichtigungen/Migrationen außerdem nur mit
      // „Erweiterte Funktionen“ (advanced-only).
      'webhooks' || 'notifiers' => !p.known ||
          (p.advanced && (!mealie330 || p.admin || p.canManageHousehold)),
      'migrations' => !p.known || p.advanced,
      // Mealie-Administration (Sicherungen, Wartung, Website) nur für Admins.
      'admin' => p.known && p.admin,
      // KI-Anbieter: Mealie verlangt das Recht „Verwalten" (can_manage).
      'aiproviders' => p.known && p.canManage,
      'debug' => p.known,
      _ => true,
    };

/// Orange „1" auf der Update-Kachel, solange ein neueres Release bereitsteht
/// (Desktop; der Start-Check füllt den Status).
int? _pendingUpdates(WidgetRef ref) {
  if (!PlatformFeatures.webAppTools) return null;
  final status = ref.watch(appUpdateProvider.select((s) => s.status));
  return status == UpdateStatus.available || status == UpdateStatus.ready
      ? 1
      : null;
}

List<_QuickItem> _allTiles(BuildContext context, AppLocalizations l,
        {required UserPermissions perms,
        bool v330 = false,
        int? recipeCount,
        int? shoppingCount,
        String? shoppingTitle,
        int? updateCount,
        int? matchCount}) =>
    _allTilesUnfiltered(context, l,
            recipeCount: recipeCount,
            shoppingCount: shoppingCount,
            shoppingTitle: shoppingTitle,
            updateCount: updateCount,
            matchCount: matchCount)
        .where((q) => tileAllowed(q.key, perms, mealie330: v330))
        .toList();

List<_QuickItem> _allTilesUnfiltered(BuildContext context, AppLocalizations l,
        {int? recipeCount,
        int? shoppingCount,
        String? shoppingTitle,
        int? updateCount,
        int? matchCount}) =>
    <_QuickItem>[
      _QuickItem('recipes', Icons.restaurant_menu_rounded, _TileColor.accent,
          l.recipes, recipeCount, () => context.go('/recipes')),
      _QuickItem(
          'shopping',
          Icons.shopping_cart_rounded,
          _TileColor.green,
          shoppingTitle ?? _clean(l.shoppingList),
          shoppingCount,
          () => context.go('/shopping')),
      _QuickItem('mealplan', Icons.event_rounded, _TileColor.blue,
          _clean(l.essensplan), null, () => context.go('/mealplan')),
      _QuickItem('import', Icons.add_rounded, _TileColor.accent, l.importRecipe,
          null, () => context.push('/import')),
      _QuickItem('cookfriends', Icons.group_add_rounded, _TileColor.blue,
          l.cookFriends, null, () => context.push('/cook-friends')),
      _QuickItem('timeline', Icons.timeline_rounded, _TileColor.blue,
          l.timelineTitle, null, () => context.push('/timeline')),
      _QuickItem('favorites', Icons.favorite_rounded, _TileColor.accent,
          l.favoritesTitle, null, () => context.push('/favorites')),
      _QuickItem('recent', Icons.history_rounded, _TileColor.green,
          l.recentlyViewedTitle, null, () => context.push('/recent')),
      // Zahl = Rezepte auf dem Tablett.
      _QuickItem('recipematch', Icons.style_rounded, _TileColor.accent,
          l.recipeMatchTitle, matchCount, () => context.push('/recipe-match')),
      _QuickItem('weekplanner', Icons.auto_fix_high_rounded, _TileColor.blue,
          l.weekPlannerTitle, null, () => context.push('/week-planner')),
      _QuickItem('leftovers', Icons.search_rounded, _TileColor.purple,
          _clean(l.resteverwertung), null, () => context.push('/leftovers')),
      _QuickItem('cookbooks', Icons.menu_book_rounded, _TileColor.purple,
          l.cookbooks, null, () => context.push('/cookbooks')),
      _QuickItem('tools', Icons.kitchen_rounded, _TileColor.green, l.toolsTitle,
          null, () => context.push('/organizers/tools')),
      _QuickItem('categories', Icons.category_rounded, _TileColor.purple,
          l.categories, null, () => context.push('/organizers/categories')),
      _QuickItem('tags', Icons.sell_rounded, _TileColor.accent, l.tags, null,
          () => context.push('/organizers/tags')),
      _QuickItem('foods', kAppleIcon, _TileColor.green, l.foodsTitle, null,
          () => context.push('/data/foods')),
      _QuickItem('units', kMeasuringCupIcon, _TileColor.accent, l.unitsTitle,
          null, () => context.push('/data/units')),
      _QuickItem('labels', Icons.label_rounded, _TileColor.purple,
          l.labelsTitle, null, () => context.push('/data/labels')),
      _QuickItem('shoppinglists', Icons.list_alt_rounded, _TileColor.blue,
          l.listManagementTitle, null, () => context.push('/shopping-lists')),
      _QuickItem('duplicates', Icons.difference_rounded, _TileColor.blue,
          l.duplicatesTitle, null, () => context.push('/duplicates')),
      _QuickItem('users', Icons.manage_accounts_rounded, _TileColor.purple,
          l.userManagementTitle, null, () => context.push('/users')),
      _QuickItem('households', Icons.house_rounded, _TileColor.green,
          l.householdManagementTitle, null, () => context.push('/households')),
      // KI-Anbieter + KI-Prompts — auch auf Handy/Tablet (Recht „Verwalten“).
      _QuickItem('aiproviders', Icons.auto_awesome_rounded, _TileColor.purple,
          l.aiProvidersTitle, null, () => context.push('/ai-providers')),
      // Webapp-Werkzeuge — nur in den Desktop-Apps (Windows/macOS).
      if (PlatformFeatures.webAppTools) ...[
        _QuickItem('bulkimport', Icons.playlist_add_rounded, _TileColor.accent,
            l.bulkImportTitle, null, () => context.push('/bulk-import')),
        _QuickItem('migrations', Icons.move_down_rounded, _TileColor.blue,
            l.migrationsTitle, null, () => context.push('/migrations')),
        _QuickItem('recipedata', Icons.dataset_rounded, _TileColor.purple,
            l.recipeDataTitle, null, () => context.push('/recipe-data')),
        _QuickItem('recipeactions', Icons.bolt_rounded, _TileColor.accent,
            l.recipeActionsTitle, null, () => context.push('/recipe-actions')),
        _QuickItem('webhooks', Icons.webhook_rounded, _TileColor.green,
            l.webhooksTitle, null, () => context.push('/webhooks')),
        _QuickItem(
            'notifiers',
            Icons.notifications_active_rounded,
            _TileColor.blue,
            l.notifiersTitle,
            null,
            () => context.push('/notifiers')),
        _QuickItem('updates', Icons.system_update_rounded, _TileColor.blue,
            l.updateTitle, updateCount, () => context.push('/updates')),
        _QuickItem('debug', Icons.bug_report_rounded, _TileColor.green,
            l.debugTitle, null, () => context.push('/debug')),
        _QuickItem(
            'admin',
            Icons.admin_panel_settings_rounded,
            _TileColor.purple,
            l.adminTitle,
            null,
            () => context.push('/admin')),
      ],
    ];

/// Für die globale Suche: alle Kacheln, die der Nutzer sehen darf (ohne
/// „Weiteres"). [onTap] navigiert über den übergebenen [context].
List<({String key, IconData icon, String label, VoidCallback onTap})>
    searchableHomeTiles(BuildContext context, WidgetRef ref) {
  final l = AppLocalizations.of(context)!;
  return [
    for (final q in _allTiles(context, l,
        v330: ref.read(mealie330Provider),
        perms: ref.read(userPermissionsProvider),
        shoppingTitle: ref.read(activeShoppingListNameProvider)))
      (key: q.key, icon: q.icon, label: q.label, onTap: q.onTap),
  ];
}

/// Suchfeld auf dem Startbildschirm — öffnet die Suchseite (dort wird
/// getippt). Lupe links, wie ein Eingabefeld gestaltet.
class _HomeSearchField extends StatelessWidget {
  const _HomeSearchField();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Semantics(
      button: true,
      label: l.globalSearchHint,
      child: Material(
        color: context.appCard,
        borderRadius: BorderRadius.circular(AppTokens.rMd),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppTokens.rMd),
          onTap: () => context.push('/search'),
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTokens.rMd),
              border: Border.all(color: context.appSeparator),
            ),
            child: Row(children: [
              Icon(Icons.search_rounded, color: context.appFgSub, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l.globalSearchHint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        TextStyle(color: context.appFgTertiary, fontSize: 15)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

_QuickItem _moreTile(BuildContext context, AppLocalizations l, {int? count}) =>
    _QuickItem('manage', Icons.apps_rounded, _TileColor.purple,
        l.managementTitle, count, () => context.push('/manage'));

/// Obergrenze für Kacheln auf dem Startbildschirm (User-Wunsch), inklusive
/// der festen Kachel „Weiteres".
const kMaxHomeTiles = 8;

/// So viele Kacheln lassen sich anpinnen (eine Stelle gehört „Weiteres").
const kMaxPinnedHomeTiles = kMaxHomeTiles - 1;

/// Standard-Startbildschirm (bis zur ersten eigenen Änderung) — derselbe
/// Stand wie vor den Pins.
const kDefaultHomeTiles = [
  'recipes',
  'shopping',
  'mealplan',
  'import',
  'cookfriends',
  'timeline',
];

/// Gespeicherte Startbildschirm-Auswahl inkl. Kacheln, die gerade wegen
/// fehlender Rechte versteckt sind (bleiben gespeichert, falls das Recht
/// wiederkommt). Ohne eigene Auswahl: Standard + früher angepinnte.
List<String> _storedHomeTiles(AppSettings? s) {
  final base = s?.homeTiles ??
      [...kDefaultHomeTiles, ...(s?.homePinnedTiles ?? const <String>[])];
  final seen = <String>{};
  return [
    for (final k in base)
      if (seen.add(k)) k,
  ];
}

/// Kacheln auf dem Startbildschirm: gespeicherte Auswahl, ohne die ohne Recht
/// ([allowed]), höchstens [kMaxPinnedHomeTiles]. Versteckte zählen NICHT
/// gegen die Obergrenze.
List<String> effectiveHomeTiles(AppSettings? s,
        {bool Function(String key)? allowed}) =>
    _storedHomeTiles(s)
        .where((k) => allowed?.call(k) ?? true)
        .take(kMaxPinnedHomeTiles)
        .toList();

/// Reihenfolge nach [order]; unbekannte/neue Keys behalten ihre Standard-
/// Position dahinter.
List<_QuickItem> _orderBy(List<_QuickItem> items, List<String> order) {
  final byKey = {for (final q in items) q.key: q};
  final ordered = <_QuickItem>[];
  for (final k in order) {
    final it = byKey.remove(k);
    if (it != null) ordered.add(it);
  }
  ordered.addAll(items.where((q) => byKey.containsKey(q.key)));
  return ordered;
}

// ---------------------------------------------------------------------------
// „Weiteres" (Home-Kachel) — ALLE Kacheln (die vom Startbildschirm und die
// übrigen). Pin = liegt zusätzlich auf dem Startbildschirm (max. 8 inkl.
// „Weiteres"). Lang drücken + ziehen sortiert (eigene Reihenfolge).
// ---------------------------------------------------------------------------

class ManagementScreen extends ConsumerStatefulWidget {
  const ManagementScreen({super.key});

  @override
  ConsumerState<ManagementScreen> createState() => _ManagementScreenState();
}

class _ManagementScreenState extends ConsumerState<ManagementScreen> {
  /// Scrollposition für die laufende Sitzung merken: Kacheln wie Rezepte/
  /// Einkaufsliste/Essensplan wechseln per `go` in einen Tab und schließen
  /// „Weiteres" dabei — beim Wiederöffnen sprang die Seite sonst nach oben.
  static double _lastOffset = 0;
  late final ScrollController _scroll =
      ScrollController(initialScrollOffset: _lastOffset)
        ..addListener(() => _lastOffset = _scroll.offset);

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _togglePin(BuildContext context, String key) {
    final l = AppLocalizations.of(context)!;
    final s = ref.read(settingsProvider).valueOrNull ?? const AppSettings();
    final perms = ref.read(userPermissionsProvider);
    final v330 = ref.read(mealie330Provider);
    // Gespeicherte Liste behält auch gerade versteckte Kacheln; die
    // Obergrenze zählt nur sichtbare.
    final stored = _storedHomeTiles(s);
    final visible = effectiveHomeTiles(s,
        allowed: (k) => tileAllowed(k, perms, mealie330: v330));
    if (visible.contains(key)) {
      stored.remove(key);
    } else {
      if (visible.length >= kMaxPinnedHomeTiles) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l.homeScreenFull(kMaxHomeTiles))));
        return;
      }
      stored
        ..remove(key)
        ..add(key);
    }
    HapticFeedback.selectionClick();
    ref.read(settingsProvider.notifier).save(s.copyWith(homeTiles: stored));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider).valueOrNull;
    final perms = ref.watch(userPermissionsProvider);
    final v330 = ref.watch(mealie330Provider);
    final home = effectiveHomeTiles(settings,
        allowed: (k) => tileAllowed(k, perms, mealie330: v330));
    final ordered = _orderBy(
        _allTiles(context, l,
            v330: v330,
            perms: perms,
            updateCount: _pendingUpdates(ref),
            matchCount:
                ref.watch(recipeMatchProvider.select((s) => s.tray.length)),
            shoppingTitle: ref.watch(activeShoppingListNameProvider)),
        settings?.moreTilesOrder ?? const []);

    void reorder(int from, int to) {
      if (from == to) return;
      HapticFeedback.mediumImpact();
      final keys = ordered.map((e) => e.key).toList();
      keys.insert(to, keys.removeAt(from));
      final s = settings ?? const AppSettings();
      ref
          .read(settingsProvider.notifier)
          .save(s.copyWith(moreTilesOrder: keys));
    }

    Widget tile(int i) {
      final q = ordered[i];
      final isPinned = home.contains(q.key);
      return _DraggableTile(
        index: i,
        item: q,
        onReorder: reorder,
        // Kompakter runder Pin innerhalb der Kachel (oben rechts).
        overlay: Tooltip(
          message: isPinned ? l.unpinFromHome : l.pinToHome,
          child: Material(
            color: isPinned
                ? AppTokens.accent.withValues(alpha: 0.15)
                : context.appSurface2,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => _togglePin(context, q.key),
              child: Padding(
                padding: const EdgeInsets.all(7),
                child: Icon(
                  isPinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                  size: 18,
                  color:
                      isPinned ? AppTokens.accentDeep : context.appFgTertiary,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: context.appBg,
      appBar: AppBar(title: Text(l.managementTitle)),
      body: WithCookingModeFAB(
        fullWidth: true,
        child: SafeArea(
          top: false,
          child: ListView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            children: [
              // Desktop: Hinweis aufs Anheften an die Seitenleiste.
              if (LargeScreen.isDesktop &&
                  DesktopSidebarScope.isActive(context))
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                  child: Row(children: [
                    Icon(Icons.push_pin_outlined,
                        size: 16, color: context.appFgTertiary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(l.sidebarPinHint,
                          style:
                              TextStyle(color: context.appFgSub, fontSize: 13)),
                    ),
                  ]),
                ),
              _tileGrid(LargeScreen.tileColumns(context), ordered.length, tile),
            ],
          ),
        ),
      ),
    );
  }
}

/// Zeigt nach dem ersten Frame des Startbildschirms ggf. „Was ist neu".
class _WhatsNewTrigger extends StatefulWidget {
  const _WhatsNewTrigger();

  @override
  State<_WhatsNewTrigger> createState() => _WhatsNewTriggerState();
}

class _WhatsNewTriggerState extends State<_WhatsNewTrigger> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) maybeShowWhatsNew(context);
    });
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

/// Einmal pro App-Start: Ist „Erinnere mich zum Einkaufen" an, aber fehlt
/// inzwischen „Immer"-Standort oder die Mitteilungs-Berechtigung (vom Nutzer
/// oder von iOS zurückgenommen), feuert die Erinnerung bei geschlossener App
/// still nie — dann einen Hinweis mit Weg in die Einstellungen zeigen.
class _ShoppingReminderHealthCheck extends ConsumerStatefulWidget {
  const _ShoppingReminderHealthCheck();

  @override
  ConsumerState<_ShoppingReminderHealthCheck> createState() =>
      _ShoppingReminderHealthCheckState();
}

bool _reminderCheckedThisLaunch = false;

class _ShoppingReminderHealthCheckState
    extends ConsumerState<_ShoppingReminderHealthCheck> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  Future<void> _check() async {
    if (_reminderCheckedThisLaunch) return;
    final s = await ref.read(settingsProvider.future);
    if (!s.remindToShopEnabled || s.shoppingReminderLocations.isEmpty) return;
    _reminderCheckedThisLaunch = true;
    const service = ShoppingReminderLocationService();
    final ok = await service.hasAlwaysPermission() &&
        await NotificationService.notificationsAllowed();
    if (ok || !mounted) return;
    final l = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      // Mit Knopf bleibt eine SnackBar seit Flutter 3.29 sonst STEHEN
      // (persist = action != null) — erst ein Neustart räumte sie weg.
      persist: false,
      content: Text(l.shoppingReminderInactiveHint),
      // Einheitlich 5 s für alle Banner mit Aktion.
      duration: const Duration(seconds: 5),
      action: SnackBarAction(
          label: l.openSettings, onPressed: service.openAppSettings),
    ));
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
