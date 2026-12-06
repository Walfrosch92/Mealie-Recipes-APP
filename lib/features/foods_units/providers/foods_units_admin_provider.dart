import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_service.dart';
import '../../../core/services/local_cache.dart';
import '../../recipes/providers/recipes_provider.dart';
import '../../shopping_list/providers/foods_units_provider.dart';

// ---------------------------------------------------------------------------
// Verwaltung von Lebensmitteln / Einheiten (Home-Kacheln).
//
// Hält die ROHEN Server-Objekte (Map), weil Mealie beim PUT das komplette
// Objekt ersetzt — nur so bleiben Aliase, Label, Haushalte, Standardmenge
// usw. beim Umbenennen erhalten. Cache-first wie überall. Nach jeder
// Änderung werden die Autovervollständigungs-Kataloge (Einkaufsliste,
// Editor) neu geladen.
// ---------------------------------------------------------------------------

enum FoodUnitKind {
  food('foods'),
  unit('units');

  final String path;
  const FoodUnitKind(this.path);

  static FoodUnitKind? fromPath(String? p) {
    for (final k in values) {
      if (k.path == p) return k;
    }
    return null;
  }
}

final foodsUnitsAdminProvider = AsyncNotifierProvider.family<
    FoodsUnitsAdminNotifier, List<Map<String, dynamic>>, FoodUnitKind>(
  FoodsUnitsAdminNotifier.new,
);

String foodUnitName(Map<String, dynamic> m) =>
    (m['name'] as String?)?.trim() ?? '';

/// Neuere Mealie-Versionen führen „vorrätig“ pro Haushalt
/// (`householdsWithIngredientFood`), ältere als einfaches `onHand`.
bool _usesHouseholdOnHand(Map<String, dynamic> food) =>
    food.containsKey('householdsWithIngredientFood') ||
    !food.containsKey('onHand');

/// „Vorrätig“ für den eigenen Haushalt [householdSlug] (dieselbe Regel wie
/// das Bearbeiten-Sheet). `null` = unbekannt (Haushalt noch nie ermittelt).
bool? foodOnHand(Map<String, dynamic> food, String? householdSlug) {
  if (!_usesHouseholdOnHand(food)) return food['onHand'] == true;
  if (householdSlug == null) return null;
  final households = food['householdsWithIngredientFood'] as List?;
  return households?.contains(householdSlug) ?? false;
}

class FoodsUnitsAdminNotifier
    extends FamilyAsyncNotifier<List<Map<String, dynamic>>, FoodUnitKind> {
  String get _key => 'admin_${arg.path}';

  /// Zählt lokale Änderungen: ein Hintergrund-Abruf, der VOR einer Änderung
  /// gestartet wurde, darf deren Ergebnis nicht wieder überschreiben.
  int _revision = 0;

  @override
  Future<List<Map<String, dynamic>>> build(FoodUnitKind arg) async {
    final api = ref.watch(apiServiceProvider);
    final cached = await LocalCache.loadJsonList(_key);
    if (cached.isNotEmpty) {
      Future(() async {
        try {
          await _reload(api);
        } catch (_) {/* Cache behalten */}
      });
      return _sorted(cached);
    }
    final items = await _fetch(api);
    await LocalCache.saveJsonList(_key, items);
    return items;
  }

  Future<List<Map<String, dynamic>>> _fetch(ApiService api) async {
    final raw = arg == FoodUnitKind.food
        ? await api.fetchFoods()
        : await api.fetchUnits();
    return _sorted(raw);
  }

  Future<void> _reload(ApiService api) async {
    final revision = _revision;
    final items = await _fetch(api);
    if (revision != _revision) return;
    state = AsyncData(items);
    await LocalCache.saveJsonList(_key, items);
  }

  List<Map<String, dynamic>> _sorted(List<Map<String, dynamic>> l) => [...l]
    ..sort((a, b) =>
        foodUnitName(a).toLowerCase().compareTo(foodUnitName(b).toLowerCase()));

  Future<void> refresh() async {
    try {
      await _reload(ref.read(apiServiceProvider));
    } catch (_) {/* Stand behalten */}
  }

  Future<void> _store(List<Map<String, dynamic>> list) async {
    _revision++;
    final sorted = _sorted(list);
    state = AsyncData(sorted);
    await LocalCache.saveJsonList(_key, sorted);
    // Autovervollständigung (Einkaufsliste/Editor) auf neuen Stand bringen.
    if (arg == FoodUnitKind.food) {
      ref.invalidate(foodsCatalogProvider);
    } else {
      ref.invalidate(unitsCatalogProvider);
    }
  }

  List<Map<String, dynamic>> get _current => state.valueOrNull ?? const [];

  /// Anlegen (ohne `id`) oder Aktualisieren ([data] = vollständiges Objekt).
  Future<void> save(Map<String, dynamic> data) async {
    final api = ref.read(apiServiceProvider);
    final id = data['id'] as String?;
    if (id == null || id.isEmpty) {
      final created = arg == FoodUnitKind.food
          ? await api.createFoodFull(data)
          : await api.createUnitFull(data);
      await _store([..._current, created]);
    } else {
      final updated = arg == FoodUnitKind.food
          ? await api.updateFood(data)
          : await api.updateUnit(data);
      await _replace(id, updated);
    }
  }

  /// Lebensmittel für den eigenen Haushalt als vorrätig markieren / die
  /// Markierung entfernen. Mealie ersetzt beim PUT das ganze Objekt — daher
  /// erst den aktuellen Server-Stand lesen, damit Änderungen aus der Webapp
  /// und die Markierungen ANDERER Haushalte erhalten bleiben.
  Future<void> setFoodOnHand(
      String id, String? householdSlug, bool onHand) async {
    final api = ref.read(apiServiceProvider);
    final food = await api.fetchFood(id);
    final current = foodOnHand(food, householdSlug);
    if (current == null) throw StateError('Household is unavailable');
    if (current == onHand) {
      await _replace(id, food);
      return;
    }
    if (_usesHouseholdOnHand(food)) {
      food['householdsWithIngredientFood'] = [
        for (final slug in food['householdsWithIngredientFood'] as List? ?? [])
          if (slug != householdSlug) slug,
        if (onHand) householdSlug,
      ];
    } else {
      food['onHand'] = onHand;
    }
    await _replace(id, await api.updateFood(food));
  }

  Future<void> _replace(String id, Map<String, dynamic> updated) async {
    await _store([
      for (final m in _current) m['id'] == id ? updated : m,
    ]);
    await _patchRecipes(id, updated);
  }

  /// Gecachte Rezepte auf den neuen Stand bringen (siehe
  /// [RecipesNotifier.replaceFoodUnitEverywhere]).
  Future<void> _patchRecipes(String id, Map<String, dynamic>? replacement) =>
      ref.read(recipesProvider.notifier).replaceFoodUnitEverywhere(
          unit: arg == FoodUnitKind.unit, id: id, replacement: replacement);

  Future<void> delete(Map<String, dynamic> item) async {
    final api = ref.read(apiServiceProvider);
    final id = item['id'] as String;
    if (arg == FoodUnitKind.food) {
      await api.deleteFood(id);
    } else {
      await api.deleteUnit(id);
    }
    await _store(_current.where((m) => m['id'] != id).toList());
    await _patchRecipes(id, null);
  }

  /// [from] in [to] zusammenführen — [from] verschwindet.
  Future<void> merge(Map<String, dynamic> from, Map<String, dynamic> to) async {
    final api = ref.read(apiServiceProvider);
    final fromId = from['id'] as String;
    final toId = to['id'] as String;
    if (arg == FoodUnitKind.food) {
      await api.mergeFoods(fromId, toId);
    } else {
      await api.mergeUnits(fromId, toId);
    }
    await _store(_current.where((m) => m['id'] != fromId).toList());
    await _patchRecipes(fromId, to);
  }
}
