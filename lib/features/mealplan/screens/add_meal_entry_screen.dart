import '../../recipes/providers/user_ratings_provider.dart';
import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import '../../../shared/widgets/tap_area.dart';
import '../../../shared/widgets/app_search_field.dart';
import '../../../shared/widgets/app_bar_text_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/mealie_version.dart';
import 'package:intl/intl.dart';
import 'package:mealie_recipes/l10n/app_localizations.dart';

import '../../../core/api/api_service.dart';
import '../../../core/models/mealplan_rule.dart';
import '../../../core/models/recipe_detail.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/widgets/gradient_button.dart';
import '../../../shared/widgets/dice_widgets.dart';
import '../../../shared/widgets/recipe_sort_sheet.dart';
import '../../cooking_mode/widgets/cooking_mode_fab.dart';
import '../../recipes/providers/recipes_provider.dart';
import '../providers/mealplan_provider.dart';
import '../providers/mealplan_rules_provider.dart';
import '../../../shared/widgets/recipe_image.dart';
import '../widgets/meal_type_chip_row.dart';
import '../../../core/utils/search_match.dart';
import '../../../shared/widgets/error_view.dart';

// ---------------------------------------------------------------------------
// Essenstyp → Kategorie-Stichwörter (Issue: intelligente Würfel-Filterung).
// Mealie-Kategorien sind komplett freier, haushaltseigener Text — es gibt
// keinen festen Bezug zu Frühstück/Mittag/Abend. Enthält-Suche (case-
// insensitive) gegen eine Stichwortliste über alle 23 App-Sprachen, damit
// z. B. auch eine Kategorie "Kinder-Frühstück" als Frühstück zählt,
// unabhängig davon in welcher Sprache der Haushalt seine Kategorien pflegt.
// ---------------------------------------------------------------------------

const Map<String, List<String>> _mealTypeCategoryKeywords = {
  'breakfast': [
    'frühstück',
    'breakfast',
    'desayuno',
    'petit-déjeuner',
    'petit déjeuner',
    'reggeli',
    'ontbijt',
    'śniadanie',
    'pequeno-almoço',
    'pequeno almoço',
    'café da manhã',
    'zajtrk',
    'frokost',
    'colazione',
    'завтрак',
    'frukost',
    'morgenmad',
    'snídaně',
    'aamiainen',
    'kahvaltı',
    'сніданок',
    '朝食',
    '朝ごはん',
    '아침',
    '早餐',
    '早饭',
    '早飯',
  ],
  'lunch': [
    'mittagessen',
    'mittag',
    'lunch',
    'almuerzo',
    'déjeuner',
    'ebéd',
    'obiad',
    'almoço',
    'kosilo',
    'lunsj',
    'pranzo',
    'обед',
    'oběd',
    'lounas',
    'öğle',
    'обід',
    '昼食',
    '昼ごはん',
    'ランチ',
    '점심',
    '午餐',
    '午饭',
    '午飯',
  ],
  'dinner': [
    'abendessen',
    'dinner',
    'supper',
    'cena',
    'dîner',
    'vacsora',
    'avondeten',
    'diner',
    'kolacja',
    'jantar',
    'večerja',
    'middag',
    'kveldsmat',
    'ужин',
    'aftensmad',
    'večeře',
    'illallinen',
    'päivällinen',
    'akşam yemeği',
    'вечеря',
    '夕食',
    '晩ごはん',
    'ディナー',
    '저녁',
    '晚餐',
    '晚饭',
    '晚飯',
  ],
  // Weitere Mealie-Mahlzeitentypen. Bewusst KEINE mehrdeutigen Teilwörter
  // („ital" = hu Getränk steckt in „Italienisch", „nasi" in „Nasi Goreng").
  'side': [
    'beilage',
    'side',
    'guarnición',
    'acompañamiento',
    'segundo plato',
    'accompagnement',
    'köret',
    'kisétkezés',
    'bijgerecht',
    'dodatek',
    'przystawk',
    'acompanhamento',
    'priloga',
    'tilbehør',
    'contorno',
    'гарнир',
    'tillbehör',
    'příloha',
    'lisuke',
    'garnitür',
    'гарнір',
    '副菜',
    '반찬',
    '配菜',
  ],
  'snack': [
    'snack',
    'zwischenmahlzeit',
    'imbiss',
    'merienda',
    'tentempié',
    'goûter',
    'collation',
    'rágcsa',
    'uzsonna',
    'tussendoortje',
    'przekąsk',
    'lanche',
    'petisco',
    'prigrizek',
    'mellommåltid',
    'spuntino',
    'merenda',
    'закуск',
    'перекус',
    'mellanmål',
    'mellemmåltid',
    'svačina',
    'välipala',
    'atıştırmalık',
    'おやつ',
    '間食',
    '간식',
    '小吃',
    '零食',
  ],
  'drink': [
    'getränk',
    'drink',
    'bebida',
    'boisson',
    'italok',
    'drankje',
    'dranken',
    'napój',
    'napoje',
    'pijača',
    'napitek',
    'drikke',
    'cocktail',
    'smoothie',
    'bevand',
    'напиток',
    'напитк',
    'dryck',
    'nápoj',
    'juoma',
    'çecek', // „İçecek“: toLowerCase macht aus İ ein i + Punkt
    'напій',
    'напої',
    '飲み物',
    'ドリンク',
    '음료',
    '饮品',
    '饮料',
    '飲品',
    '飲料',
  ],
  'dessert': [
    'dessert',
    'nachspeise',
    'nachtisch',
    'postre',
    'desszert',
    'toetje',
    'nagerecht',
    'deser',
    'sobremesa',
    'sladic',
    'dolci',
    'десерт',
    'efterrätt',
    'efterret',
    'dezert',
    'jälkiruoka',
    'tatlı',
    'デザート',
    '디저트',
    '甜点',
    '甜點',
  ],
};

/// Eigene Würfel-Auswahl (Zahnrad im Mahlzeitenplan): ein Rezept passt, wenn
/// es MINDESTENS EINE der gewählten Kategorien/Schlagworte hat (`c:<id>`,
/// `t:<id>`, siehe AppSettings.mealDiceFilters).
bool recipeMatchesDiceFilter(RecipeDetail recipe, List<String> filter) =>
    filter.any((f) {
      final id = f.length > 2 ? f.substring(2) : '';
      if (f.startsWith('c:')) {
        return recipe.recipeCategory.any((c) => c.id == id);
      }
      if (f.startsWith('t:')) return recipe.tags.any((t) => t.id == id);
      return false;
    });

/// Québec/Kanada verschiebt die Mahlzeiten-Wörter: „déjeuner" = Frühstück,
/// „dîner" = Mittagessen, „souper" = Abendessen (in Frankreich: déjeuner =
/// Mittag, dîner = Abend). Bei App-Sprache „fr_CA" gelten deshalb diese
/// Listen statt der gemeinsamen.
const Map<String, List<String>> _quebecMealKeywords = {
  'breakfast': ['déjeuner', 'dejeuner', 'breakfast'],
  'lunch': ['dîner', 'diner', 'lunch'],
  'dinner': ['souper', 'dinner', 'supper'],
};

bool _matchesMealType(RecipeDetail recipe, String slot, {bool quebec = false}) {
  final keywords = quebec
      // Québec weicht nur bei den Hauptmahlzeiten ab — sonst gemeinsam.
      ? (_quebecMealKeywords[slot] ?? _mealTypeCategoryKeywords[slot])
      : _mealTypeCategoryKeywords[slot];
  if (keywords == null) return true; // unbekannter Slot -> kein Filter
  return recipe.recipeCategory.any((c) {
    final name = c.name.toLowerCase();
    return keywords.any((k) => name.contains(k));
  });
}

// ---------------------------------------------------------------------------
// Add Meal Entry — mirrors iOS AddMealEntryView 1:1
// ---------------------------------------------------------------------------

class AddMealEntryScreen extends ConsumerStatefulWidget {
  final DateTime? defaultDate;
  final String? defaultRecipeId;
  final String? defaultRecipeName;

  const AddMealEntryScreen({
    super.key,
    this.defaultDate,
    this.defaultRecipeId,
    this.defaultRecipeName,
  });

  @override
  ConsumerState<AddMealEntryScreen> createState() => _AddMealEntryScreenState();
}

class _AddMealEntryScreenState extends ConsumerState<AddMealEntryScreen> {
  late DateTime _selectedDate;
  String _selectedSlot = 'lunch';
  final _searchCtrl = TextEditingController();
  String _search = '';

  /// Optionale Notiz zum Eintrag (Mealie `text`) — für Rezepte und
  /// eigene Mahlzeiten (Issue #41).
  final _noteCtrl = TextEditingController();
  bool _submitting = false;

  /// Mealie ≥ 3.30: für die ganze Woche des gewählten Datums planen.
  bool _wholeWeek = false;

  // Würfelmodus — 3 zufällige Rezeptvorschläge statt der Suchliste. Datum
  // und Slot bleiben unverändert oben wählbar, der Würfel ersetzt nur den
  // unteren Auswahlbereich (Suche ↔ 3 Vorschläge).
  final _diceRandom = Random();
  List<RecipeDetail>? _diceResults;

  // Sortierung der normalen Suchliste — dieselben 8 Optionen wie in der
  // Rezeptliste (RecipeSort/applyRecipeSort), aber als eigener, lokaler
  // Screen-State statt über den globalen recipeFilterProvider: die Wahl
  // hier soll NICHT die Sortierung der Hauptliste verändern.
  RecipeSort _sort = RecipeSort.nameAZ;

  Future<void> _rollDice(List<RecipeDetail> allRecipes,
      {bool appSelection = false}) async {
    final l = AppLocalizations.of(context)!;
    final settings = ref.read(settingsProvider).valueOrNull;

    // Vom Nutzer gewähltes System (Zahnrad): Mealie-Regeln des Haushalts
    // statt der App-eigenen Auswahl.
    if (!appSelection && (settings?.mealDiceUseMealieRules ?? false)) {
      await _rollWithMealieRules(allRecipes);
      return;
    }

    final filter = settings?.mealDiceFilters[_selectedSlot] ?? const [];

    // Eigene Auswahl für diese Mahlzeit → NUR passende Rezepte, kein
    // Auffüllen mit fremden (der Nutzer hat bewusst eingeschränkt).
    if (filter.isNotEmpty) {
      final matching = allRecipes
          .where((r) => recipeMatchesDiceFilter(r, filter))
          .toList()
        ..shuffle(_diceRandom);
      if (matching.isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.mealDiceNoMatches)));
        return;
      }
      if (matching.length < 3) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l.mealDiceFewMatches(matching.length))));
      }
      setState(() {
        _diceResults = matching.take(3).toList();
        _search = '';
        _searchCtrl.clear();
      });
      return;
    }

    // Keine eigene Auswahl: einmalig erklären, dass automatisch nach
    // Stichwörtern gewählt wird und wo man das einstellt.
    if (!(settings?.hideMealDiceAutoHint ?? false)) {
      final dontShow = await _showAutoHint();
      if (!mounted) return;
      if (dontShow && settings != null) {
        await ref
            .read(settingsProvider.notifier)
            .save(settings.copyWith(hideMealDiceAutoHint: true));
        if (!mounted) return;
      }
    }

    if (allRecipes.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.diceNotEnoughRecipes)),
      );
      return;
    }
    // Priorisiert Rezepte, deren Kategorie zum gewählten Essenstyp passt;
    // reicht die Trefferzahl nicht für 3 Vorschläge, füllt der Rest
    // zufällig aus allen übrigen Rezepten auf (statt eine Fehlermeldung zu
    // zeigen) — es gibt also immer 3 Vorschläge, sobald genug Rezepte
    // insgesamt vorhanden sind.
    final quebec =
        ref.read(settingsProvider).valueOrNull?.selectedLanguage == 'fr_CA';
    final matching = allRecipes
        .where((r) => _matchesMealType(r, _selectedSlot, quebec: quebec))
        .toList()
      ..shuffle(_diceRandom);
    final others = allRecipes
        .where((r) => !_matchesMealType(r, _selectedSlot, quebec: quebec))
        .toList()
      ..shuffle(_diceRandom);
    final combined = [...matching, ...others].take(3).toList();
    setState(() {
      _diceResults = combined;
      _search = '';
      _searchCtrl.clear();
    });
  }

  /// Würfelt nach den Mealie-Regeln — wie der Zufallsknopf der Webapp:
  /// alle für Tag + Mahlzeit passenden Regeln UND-verknüpft, der Server wertet
  /// den Filter aus. Greift keine Regel, wählt der Würfel wie Mealie aus allen
  /// Rezepten. Cache-first: die Treffer je Filter werden gespeichert und
  /// offline wiederverwendet; gab es für den Filter noch nie Treffer vom
  /// Server, fällt der Würfel offline auf die App-Auswahl zurück.
  Future<void> _rollWithMealieRules(List<RecipeDetail> allRecipes) async {
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    List<MealPlanRule> rules;
    try {
      rules = await ref.read(mealplanRulesProvider.future);
    } catch (_) {
      rules = const [];
    }
    final filter = combinedRuleFilter(rules, _selectedDate, _selectedSlot,
        weekEntry: _wholeWeek);
    var pool = allRecipes;
    var filtered = false;
    if (filter != null) {
      Set<String>? ids;
      try {
        ids = (await ref
                .read(apiServiceProvider)
                .fetchRecipeSummariesByQueryFilter(filter))
            .map((r) => r.id)
            .toSet();
        unawaited(saveMealRuleMatches(filter, ids));
      } catch (_) {
        ids = await loadMealRuleMatches(filter);
      }
      if (!mounted) return;
      if (ids == null) {
        messenger.showSnackBar(SnackBar(content: Text(l.mealRulesOffline)));
        await _rollDice(allRecipes, appSelection: true);
        return;
      }
      pool = allRecipes.where((r) => ids!.contains(r.id)).toList();
      filtered = true;
    }
    if (!mounted) return;
    if (pool.isEmpty) {
      messenger.showSnackBar(SnackBar(
          content:
              Text(filtered ? l.mealRulesNoMatches : l.diceNotEnoughRecipes)));
      return;
    }
    final picks = List.of(pool)..shuffle(_diceRandom);
    if (filtered && picks.length < 3) {
      messenger.showSnackBar(
          SnackBar(content: Text(l.mealDiceFewMatches(picks.length))));
    }
    setState(() {
      _diceResults = picks.take(3).toList();
      _search = '';
      _searchCtrl.clear();
    });
  }

  void _exitDiceMode() => setState(() => _diceResults = null);

  /// Hinweis „automatische Auswahl" mit „Nicht mehr anzeigen". Liefert true,
  /// wenn der Nutzer ihn abbestellt hat.
  Future<bool> _showAutoHint() async {
    var dontShow = false;
    await showDialog<void>(
      context: context,
      builder: (ctx) {
        final l = AppLocalizations.of(ctx)!;
        return StatefulBuilder(
          builder: (ctx, setLocal) => AlertDialog(
            // Querformat/Tastatur: Inhalt scrollt, Knöpfe bleiben sichtbar.
            scrollable: true,
            backgroundColor: ctx.appCard,
            title: Row(
              children: [
                const Icon(Icons.casino_rounded, color: AppTokens.accentDeep),
                const SizedBox(width: 10),
                Expanded(child: Text(l.mealDiceAutoHintTitle)),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.mealDiceAutoHintBody,
                    style: TextStyle(color: ctx.appFgSub, height: 1.4)),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () => setLocal(() => dontShow = !dontShow),
                  child: Row(
                    children: [
                      Checkbox(
                        value: dontShow,
                        onChanged: (v) => setLocal(() => dontShow = v ?? false),
                      ),
                      Expanded(child: Text(l.dontShowAgain)),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l.ok),
              ),
            ],
          ),
        );
      },
    );
    return dontShow;
  }

  void _showSortSheet(BuildContext context) {
    showModalBottomSheet(
      useSafeArea: true,
      context: context,
      isScrollControlled: true,
      builder: (sheetCtx) => RecipeSortSheet(
        current: _sort,
        onSelect: (sort) {
          setState(() => _sort = sort);
          Navigator.of(sheetCtx).pop();
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.defaultDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  String _fmtDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Liefert true, wenn der Eintrag angelegt (und der Screen geschlossen)
  /// wurde.
  Future<bool> _add({String? recipeId, String? title}) async {
    if (_submitting) return false;
    setState(() => _submitting = true);
    try {
      // Ganze Woche: Eintrag beginnt am Wochenbeginn (Mealie-Einstellung).
      final date = _wholeWeek
          ? startOfWeek(_selectedDate, ref.read(weekStartWeekdayProvider))
          : _selectedDate;
      await ref.read(mealplanProvider.notifier).addEntry(
            date: _fmtDate(date),
            entryType: _selectedSlot,
            recipeId: recipeId,
            title: title,
            text: _noteCtrl.text,
            week: _wholeWeek,
          );
      if (mounted) Navigator.pop(context);
      return true;
    } catch (e) {
      if (!mounted) return false;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(userErrorMessage(e))),
      );
      return false;
    }
  }

  /// Suche ohne Treffer → leeres Rezept mit dem Suchbegriff als Namen
  /// anlegen, gleich einplanen und im Editor öffnen (Issue #41) — wie
  /// „Rezept erstellen" im Import-Screen.
  Future<void> _addNewRecipe(String name) async {
    name = name.trim();
    if (name.isEmpty || _submitting) return;
    final l = AppLocalizations.of(context)!;
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _submitting = true);
    RecipeDetail recipe;
    try {
      recipe = await ref.read(apiServiceProvider).createRecipe({'name': name});
      await ref.read(recipesProvider.notifier).upsertOne(recipe);
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
          SnackBar(content: Text(mealieErrorMessage(e) ?? l.createFailed)));
      return;
    }
    if (!mounted) return;
    setState(() => _submitting = false);
    // Nur wenn das Einplanen geklappt hat (Screen geschlossen): Editor auf.
    // Sonst steht das neue Rezept jetzt in der Suchliste zur Auswahl.
    if (await _add(recipeId: recipe.id)) {
      unawaited(router.push('/recipes/${recipe.id}/edit'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final recipesAsync = ref.watch(recipesProvider);
    final hasLockedRecipe = widget.defaultRecipeId != null;
    final settings = ref.watch(settingsProvider).valueOrNull;
    final baseUrl = settings?.serverUrl ?? '';
    final token = settings?.apiToken ?? '';

    return Scaffold(
      backgroundColor: context.appBg,
      appBar: AppBar(
        leading: AppBarTextButton(
          label: l.cancel,
          onPressed: () => Navigator.pop(context),
        ),
        leadingWidth: AppBarTextButton.leadingWidth,
        title: Text(l.planMeal),
        centerTitle: true,
        actions: [
          if (!hasLockedRecipe)
            IconButton(
              icon: Icon(Icons.swap_vert_rounded, color: context.appFg),
              tooltip: l.sortRecipes,
              onPressed: () => _showSortSheet(context),
            ),
        ],
      ),
      body: WithCookingModeFAB(
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Locked recipe (when pre-selected)
              if (hasLockedRecipe)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(l.selectedRecipe,
                            style: TextStyle(
                                color: context.appFgSub, fontSize: 14)),
                      ),
                      const SizedBox(height: 8),
                      PremiumCard(
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(AppTokens.rSm),
                                gradient: AppTokens.accentGradient,
                                boxShadow: context.appAccentGlow,
                              ),
                              child: const Icon(Icons.restaurant_menu_rounded,
                                  color: Colors.white, size: 21),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(widget.defaultRecipeName ?? '',
                                  style: TextStyle(
                                      fontFamily: 'PlusJakartaSans',
                                      color: context.appFg,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              if (hasLockedRecipe) const SizedBox(height: 16),

              // Date picker row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.selectDate,
                        style: TextStyle(
                            color: context.appFg,
                            fontSize: 16,
                            fontWeight: FontWeight.w600)),
                    TapArea(
                      onTap: _pickDate,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 9),
                        decoration: BoxDecoration(
                          color: context.appCard,
                          borderRadius: BorderRadius.circular(AppTokens.rSm),
                          border:
                              Border.all(color: context.appSeparator, width: 1),
                          boxShadow: context.appShadowSm,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.calendar_today_rounded,
                                size: 15, color: AppTokens.accentDeep),
                            const SizedBox(width: 7),
                            Text(
                              DateFormat('dd.MM.yyyy').format(_selectedDate),
                              style: TextStyle(
                                  color: context.appFg,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Mealie ≥ 3.30: „Für die ganze Woche planen“ (wie die Webapp).
              if (ref.watch(mealie330Provider))
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 8, 0),
                  child: SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeTrackColor: AppTokens.accent,
                    value: _wholeWeek,
                    onChanged: (v) => setState(() => _wholeWeek = v),
                    title: Text(l.mealplanPlanWholeWeek,
                        style: TextStyle(
                            color: context.appFg,
                            fontSize: 15,
                            fontWeight: FontWeight.w600)),
                    subtitle: _wholeWeek
                        ? Text(
                            l.mealplanPlanWholeWeekRange(
                              DateFormat.MMMd(Localizations.localeOf(context)
                                      .toString())
                                  .format(startOfWeek(_selectedDate,
                                      ref.watch(weekStartWeekdayProvider))),
                              DateFormat.MMMd(Localizations.localeOf(context)
                                      .toString())
                                  .format(addDays(
                                      startOfWeek(_selectedDate,
                                          ref.watch(weekStartWeekdayProvider)),
                                      6)),
                            ),
                            style: TextStyle(
                                color: context.appFgSub, fontSize: 13))
                        : null,
                  ),
                ),
              const SizedBox(height: 16),

              // Slot segmented picker
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _SlotSegmented(
                  selected: _selectedSlot,
                  onChanged: (s) => setState(() => _selectedSlot = s),
                  l: l,
                ),
              ),
              const SizedBox(height: 12),

              // Notiz zum Eintrag (Mealie `text`), z. B. „doppelte Menge,
              // Gäste kommen" — gilt nur für diesen Tag (Issue #41).
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _noteCtrl,
                  minLines: 1,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  style: TextStyle(color: context.appFg),
                  decoration: InputDecoration(
                    hintText: l.mealplanNoteHint,
                    hintStyle: TextStyle(color: context.appFgSub),
                    prefixIcon: Icon(Icons.sticky_note_2_outlined,
                        color: context.appFgSub),
                    filled: true,
                    fillColor: context.appCard,
                    isDense: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppTokens.rXs),
                        borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Locked recipe → confirm button; else → searchable recipe list
              if (hasLockedRecipe)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GradientButton(
                    label: l.confirmMeal,
                    icon: Icons.check_circle_rounded,
                    onTap: _submitting
                        ? null
                        : () => _add(recipeId: widget.defaultRecipeId),
                  ),
                )
              else
                Expanded(
                  child: Column(
                    children: [
                      // Search field + Würfel-Button (3 zufällige Vorschläge)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: AppSearchField(
                                controller: _searchCtrl,
                                hintText: l.searchRecipes,
                                onChanged: (v) => setState(() {
                                  _search = v;
                                  // Tippen beendet den Würfelmodus wieder —
                                  // Suche und Würfel-Vorschläge sind exklusiv.
                                  _diceResults = null;
                                }),
                              ),
                            ),
                            const SizedBox(width: 10),
                            DiceButton(
                              onTap: recipesAsync.valueOrNull == null
                                  ? null
                                  : () => _rollDice(recipesAsync.valueOrNull!),
                              tooltip: l.diceModeButton,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: _diceResults != null
                            ? _diceResultsView(
                                context, _diceResults!, l, baseUrl, token)
                            : recipesAsync.when(
                                loading: () => const Center(
                                    child: CircularProgressIndicator()),
                                error: (e, _) => ErrorRetryView(
                                  error: e,
                                  onRetry: () => ref
                                      .read(recipesProvider.notifier)
                                      .refresh(),
                                ),
                                data: (recipes) => _recipeList(
                                    context, recipes, l, baseUrl, token),
                              ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recipeList(BuildContext context, List<RecipeDetail> recipes,
      AppLocalizations l, String baseUrl, String token) {
    final terms = searchTerms(_search);
    final filtered = recipes
        .where((r) => recipeMatchesSearch(r, terms, includeDescription: false))
        .toList();
    applyRecipeSort(filtered, _sort,
        ownRatings: ref.watch(userRatingsProvider).valueOrNull ?? const {});

    return ListView(
      children: [
        ...filtered.map((recipe) => ListTile(
              leading: _SearchThumbnail(
                  recipe: recipe, baseUrl: baseUrl, token: token),
              title: Text(recipe.name, style: TextStyle(color: context.appFg)),
              trailing: Icon(Icons.add_circle_rounded,
                  color: Theme.of(context).colorScheme.primary),
              onTap: () => _add(recipeId: recipe.id),
            )),
        // Keine Treffer: als eigene Mahlzeit (Notiz) eintragen oder gleich
        // ein leeres Rezept anlegen (Issue #41).
        if (_search.trim().isNotEmpty && filtered.isEmpty) ...[
          ListTile(
            leading: Icon(Icons.sticky_note_2_outlined,
                color: Theme.of(context).colorScheme.primary),
            title: Text('${l.addCustomMeal} "${_search.trim()}"',
                style: TextStyle(color: context.appFg)),
            onTap: () => _add(title: _search.trim()),
          ),
          ListTile(
            leading: Icon(Icons.post_add_rounded,
                color: Theme.of(context).colorScheme.primary),
            title: Text(l.mealplanCreateRecipe(_search.trim()),
                style: TextStyle(color: context.appFg)),
            subtitle: Text(l.mealplanCreateRecipeSubtitle,
                style: TextStyle(color: context.appFgSub, fontSize: 13)),
            onTap: () => _addNewRecipe(_search),
          ),
        ],
      ],
    );
  }

  // Würfelmodus-Ergebnis: Titel + Neu-würfeln/Zurück-Aktionen, darunter die
  // 3 vorgeschlagenen Rezepte inkl. Bild. Auswahl plant die Mahlzeit direkt
  // ein (Datum/Slot sind oben bereits gewählt).
  Widget _diceResultsView(BuildContext context, List<RecipeDetail> results,
      AppLocalizations l, String baseUrl, String token) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(l.diceModeTitle,
                  style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      color: context.appFg,
                      fontSize: 15,
                      fontWeight: FontWeight.w700)),
            ),
            // Kein separater „Neu würfeln"-Button — der Würfel-Button oben
            // neben der Suche funktioniert jederzeit erneut, ein zweiter
            // Button dafür wäre redundant.
            IconButton(
              tooltip: l.diceBackToSearch,
              icon: Icon(Icons.close_rounded, color: context.appFgSub),
              onPressed: _exitDiceMode,
            ),
          ],
        ),
        const SizedBox(height: 4),
        ...results.map((recipe) => DiceRecipeCard(
              recipe: recipe,
              baseUrl: baseUrl,
              token: token,
              onTap: () => _add(recipeId: recipe.id),
            )),
      ],
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && mounted) setState(() => _selectedDate = picked);
  }
}

// ---------------------------------------------------------------------------
// Slot segmented control — mirrors iOS segmented Picker (🍳/🥪/🍽)
// ---------------------------------------------------------------------------

class _SlotSegmented extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  final AppLocalizations l;

  const _SlotSegmented({
    required this.selected,
    required this.onChanged,
    required this.l,
  });

  @override
  Widget build(BuildContext context) {
    // Alle Mahlzeitentypen wie in Mealie-Web (vorher nur Frühstück/Mittag/
    // Abend) — eine Zeile, seitlich wischbar.
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.appCard,
        borderRadius: BorderRadius.circular(AppTokens.rSm),
        border: Border.all(color: context.appSeparator, width: 1),
        boxShadow: context.appShadowSm,
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: MealTypeChipRow(selected: selected, onChanged: onChanged),
    );
  }
}

// ---------------------------------------------------------------------------
// Würfel-Button — löst 3 zufällige Rezeptvorschläge aus. Kein Swift-Original,
// reine App-eigene Funktion (analog zu RecipePdfService, siehe
// [[project-flutter-migration]]).
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// Kleines Vorschaubild für die normale Suchliste — dieselbe Bild-URL/Auth-
// Konvention wie RecipeCard (recipe_list_screen) und _DiceRecipeCard oben,
// nur kompakter (ListTile-leading statt volle Karte), da hier potenziell
// sehr viele Treffer untereinander stehen.
// ---------------------------------------------------------------------------

class _SearchThumbnail extends StatelessWidget {
  final RecipeDetail recipe;
  final String baseUrl;
  final String token;

  const _SearchThumbnail({
    required this.recipe,
    required this.baseUrl,
    required this.token,
  });

  String get _imageUrl =>
      '$baseUrl/api/media/recipes/${recipe.id}/images/original.webp';

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTokens.rXs),
      child: SizedBox(
        width: 48,
        height: 48,
        child: RecipeImage(
          recipeId: recipe.id,
          imageUrl: _imageUrl,
          placeholder: _placeholder,
        ),
      ),
    );
  }

  Widget _placeholder(BuildContext context) => Container(
        color: context.appSurface2,
        child: Icon(Icons.restaurant_rounded,
            size: 18, color: context.appFgTertiary),
      );
}
