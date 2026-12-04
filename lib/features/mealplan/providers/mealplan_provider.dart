import 'dart:async' show unawaited;
import 'dart:convert';
import 'package:dio/dio.dart' show DioException;

import 'package:collection/collection.dart' show mergeSort;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_service.dart';
import '../../../core/models/mealplan_entry.dart';
import '../../../core/providers/cached_json_list.dart';
import '../../../core/providers/permissions_provider.dart';
import '../../../core/services/local_cache.dart';
import '../../../core/utils/meal_types.dart';

// ---------------------------------------------------------------------------
// Date helpers — mirror iOS Calendar.startOfWeek + ISO week number
// ---------------------------------------------------------------------------

DateTime startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);

/// Kalendertage addieren (Mitternacht bleibt Mitternacht). NIE
/// `add(Duration(days: n))` für Kalendertage: über die Zeitumstellung hinweg
/// sind das 23/25 Stunden zu viel/wenig — „nächste Woche" landete am
/// 25.10. auf Sonntag 23:00 und damit wieder in derselben Woche.
DateTime addDays(DateTime d, int days) =>
    DateTime(d.year, d.month, d.day + days);

/// Wochenanfang von [d]. [firstWeekday] in Dart-Zählung (1 = Montag …
/// 7 = Sonntag); kommt aus Mealies Haushalts-Einstellung, siehe
/// [weekStartWeekdayProvider].
DateTime startOfWeek(DateTime d, [int firstWeekday = DateTime.monday]) {
  final back = (d.weekday - firstWeekday + 7) % 7;
  return addDays(startOfDay(d), -back);
}

/// Mealie `firstDayOfWeek` (0 = Sonntag, 1 = Montag … 6 = Samstag, wie die
/// Webapp) → Dart-Wochentag (1 = Montag … 7 = Sonntag).
int dartWeekdayFromMealie(int mealieDay) =>
    mealieDay % 7 == 0 ? DateTime.sunday : mealieDay % 7;

/// Wochenbeginn des EIGENEN Haushalts aus Mealie (Haushalts-Einstellung
/// „Erster Tag der Woche"). Kommt aus der zwischengespeicherten
/// Haushaltsliste (/api/groups/households) → auch offline. Unbekannt
/// (noch nie geladen, alte Mealie-Version) → Montag wie bisher.
final weekStartWeekdayProvider = Provider<int>((ref) {
  final own = ref.watch(userPermissionsProvider).householdId;
  final households = ref.watch(householdsListProvider).valueOrNull;
  if (own == null || households == null) return DateTime.monday;
  for (final h in households) {
    if (h['id']?.toString() != own) continue;
    final v = (h['preferences'] as Map?)?['firstDayOfWeek'];
    if (v is num) return dartWeekdayFromMealie(v.toInt());
  }
  return DateTime.monday;
});

/// Wochenbeginn in Mealie ändern (eigener Haushalt; Recht „Haushalt
/// verwalten"). PUT ersetzt ALLE Haushalts-Einstellungen → aktuellen Stand
/// holen, nur `firstDayOfWeek` ändern. Danach die Haushaltsliste neu laden,
/// damit Essensplan und Webapp sofort übereinstimmen.
Future<void> setHouseholdFirstDayOfWeek(WidgetRef ref, int mealieDay) async {
  final api = ref.read(apiServiceProvider);
  final current = await api.fetchHouseholdPreferences();
  const keys = [
    'privateHousehold',
    'lockRecipeEditsFromOtherHouseholds',
    'firstDayOfWeek',
    'showAnnouncements',
    'recipePublic',
    'recipeShowNutrition',
    'recipeShowAssets',
    'recipeLandscapeView',
    'recipeDisableComments',
  ];
  await api.updateHouseholdPreferences({
    for (final k in keys)
      if (current.containsKey(k)) k: current[k],
    'firstDayOfWeek': mealieDay,
  });
  await ref.read(householdsListProvider.notifier).refresh();
}

/// ISO-8601 week number — mirrors iOS calendarWeekNumber()
int isoWeekNumber(DateTime date) {
  // In UTC rechnen: lokal fehlte im Sommer eine Stunde zum 1. Januar,
  // `inDays` rundete ab — 2026 war die KW von April bis Oktober um 1 zu klein.
  final d = DateTime.utc(date.year, date.month, date.day);
  // Thursday in current week decides the year
  final thursday = DateTime.utc(d.year, d.month, d.day + 4 - d.weekday);
  final firstDayOfYear = DateTime.utc(thursday.year, 1, 1);
  final diff = thursday.difference(firstDayOfYear).inDays;
  return 1 + (diff ~/ 7);
}

// ---------------------------------------------------------------------------
// Current week start (the week currently being viewed) — mirrors iOS currentWeekStart
// ---------------------------------------------------------------------------

// Hängt am Wochenbeginn aus Mealie: ändert er sich, springt die Ansicht auf
// die aktuelle Woche mit dem neuen Starttag.
final currentWeekStartProvider = StateProvider<DateTime>(
    (ref) => startOfWeek(DateTime.now(), ref.watch(weekStartWeekdayProvider)));

// ---------------------------------------------------------------------------
// All mealplan entries grouped by day — mirrors iOS MealplanViewModel.entriesByDay
// ---------------------------------------------------------------------------

final mealplanProvider =
    AsyncNotifierProvider<MealplanNotifier, Map<DateTime, List<MealplanEntry>>>(
        MealplanNotifier.new);

/// Mealie ≥ 3.30: Einträge für eine ganze Woche (`endDate`). Sie stehen
/// bewusst NICHT in [mealplanProvider] (nach Tagen gruppiert) — sonst
/// erschienen sie überall als Mahlzeit ihres ersten Tages (Start, Widget,
/// Woche planen, Uhr). Wird mit jedem State des Essensplans neu gelesen.
final mealplanWeekEntriesProvider = Provider<List<MealplanEntry>>((ref) {
  ref.watch(mealplanProvider);
  return ref.read(mealplanProvider.notifier).weekEntries;
});

/// Wochen-Einträge, deren Zeitraum die Woche ab [weekStart] berührt.
List<MealplanEntry> weekEntriesFor(
    List<MealplanEntry> all, DateTime weekStart) {
  final first = startOfDay(weekStart);
  final last = addDays(first, 6);
  return [
    for (final e in all)
      if (() {
        final s = DateTime.tryParse(e.date);
        final end = DateTime.tryParse(e.endDate ?? '');
        if (s == null) return false;
        return !startOfDay(s).isAfter(last) &&
            !startOfDay(end ?? s).isBefore(first);
      }())
        e,
  ]..sort((a, b) {
      final byDate = a.date.compareTo(b.date);
      return byDate != 0 ? byDate : compareMealplanEntries(a, b);
    });
}

/// Reihenfolge innerhalb eines Tages bzw. einer Woche. Mealie ≥ 3.32 liefert
/// `position` (gespeicherte Reihenfolge, wie die Webapp sie zeigt — auch
/// Abendessen vor Mittagessen, wenn so sortiert); ältere Server bzw. alter
/// Cache ohne `position` → Mahlzeiten-Reihenfolge (Frühstück … Nachspeise).
int compareMealplanEntries(MealplanEntry a, MealplanEntry b) {
  final pa = a.position, pb = b.position;
  if (pa != null && pb != null) {
    final c = pa.compareTo(pb);
    if (c != 0) return c;
    return (int.tryParse(a.id) ?? 0).compareTo(int.tryParse(b.id) ?? 0);
  }
  return mealTypeOrder(a.entryType).compareTo(mealTypeOrder(b.entryType));
}

/// Mealie meldet beim Umsortieren 409: Einträge des Tages haben sich auf dem
/// Server geändert (z. B. jemand anderes hat geplant). Der Essensplan wird
/// dann neu geladen.
class MealplanReorderConflict implements Exception {
  const MealplanReorderConflict();
}

class MealplanNotifier
    extends AsyncNotifier<Map<DateTime, List<MealplanEntry>>> {
  // Signatur der zuletzt übernommenen Server-Liste — der Hintergrund-Abgleich
  // schreibt den state nur bei tatsächlicher Änderung (kein Flackern).
  String? _lastSig;

  /// Wochen-Einträge (Mealie ≥ 3.30), getrennt von den Tagen gehalten —
  /// siehe [mealplanWeekEntriesProvider]. Wird in [_groupByDay] gesetzt.
  List<MealplanEntry> weekEntries = const [];

  // OFFLINE-FIRST (App-weites Muster): gecachte Einträge sofort anzeigen,
  // im Hintergrund mit dem Server abgleichen; schlägt der Abgleich fehl,
  // bleibt der Cache-Stand stehen. Vorher lud der Provider bei jedem Build
  // direkt vom Server und der Essensplan war offline leer.
  @override
  Future<Map<DateTime, List<MealplanEntry>>> build() async {
    final api = ref.watch(apiServiceProvider);
    final cached = await LocalCache.loadMealplanEntries();
    if (cached.isNotEmpty) {
      _lastSig = _signature(cached);
      Future.microtask(_refreshFromServer);
      return _groupByDay(cached);
    }
    try {
      final entries = await api.fetchAllMealplanEntries();
      await LocalCache.saveMealplanEntries(entries);
      _lastSig = _signature(entries);
      return _groupByDay(entries);
    } catch (_) {
      // Mirror iOS MealplanViewModel.fetchMealplanAsync: bei Fehler keine
      // Daten verlieren — der iOS-Kommentar dazu lautet "WICHTIG: Behalte
      // alte Daten bei Fehler, leere sie nicht!". Beim allerersten Load
      // gibt es noch keinen Vorzustand, also leere Map (UI zeigt EmptyState).
      return {};
    }
  }

  Future<void> _refreshFromServer() async {
    try {
      final api = ref.read(apiServiceProvider);
      final entries = await api.fetchAllMealplanEntries();
      final sig = _signature(entries);
      if (sig == _lastSig) return; // unverändert → nichts anfassen
      await LocalCache.saveMealplanEntries(entries);
      _lastSig = sig;
      state = AsyncData(_groupByDay(entries));
    } catch (_) {/* offline / Server nicht erreichbar → Cache behalten */}
  }

  String _signature(List<MealplanEntry> entries) =>
      jsonEncode(entries.map((e) => e.toJson()).toList());

  Map<DateTime, List<MealplanEntry>> _groupByDay(List<MealplanEntry> entries) {
    final map = <DateTime, List<MealplanEntry>>{};
    weekEntries = [
      for (final e in entries)
        if (e.isWeekEntry) e
    ];
    for (final e in entries) {
      if (e.isWeekEntry) continue;
      final parsed = DateTime.tryParse(e.date);
      if (parsed == null) continue;
      final key = startOfDay(parsed);
      map.putIfAbsent(key, () => []).add(e);
    }
    // Innerhalb eines Tages: gespeicherte Reihenfolge (Mealie ≥ 3.32), sonst
    // Mahlzeiten-Reihenfolge (Frühstück … Nachspeise) — stabil, damit
    // gleiche Typen ihre Reihenfolge behalten.
    for (final list in map.values) {
      mergeSort(list, compare: compareMealplanEntries);
    }
    return map;
  }

  List<MealplanEntry> _flatten(Map<DateTime, List<MealplanEntry>>? grouped) {
    if (grouped == null) return [...weekEntries];
    return [for (final list in grouped.values) ...list, ...weekEntries];
  }

  /// Aktuellen State in den Cache spiegeln (nach lokalen Mutationen).
  Future<void> _persistState() async {
    final flat = _flatten(state.valueOrNull);
    _lastSig = _signature(flat);
    await LocalCache.saveMealplanEntries(flat);
  }

  // mirrors iOS addMeal / addMealEntry — Payload-Struktur 1:1 zu Swifts
  //   Payload(date, entryType, recipeId, title)
  // mit der Mutex-Regel `title: recipeId == nil ? note : nil`.
  /// [text]: optionale Notiz zum Eintrag — auch bei Rezepten (Issue #41).
  /// Liefert den angelegten Eintrag (Server-Echo) — z. B. für „Rückgängig".
  /// [recipeScale]: Portionen-Faktor (Mealie ≥ 3.29, nur mit Rezept; Aufrufer
  /// prüft die Version) — Issue #54.
  Future<MealplanEntry> addEntry({
    required String date,
    required String entryType,
    String? recipeId,
    String? title,
    String? text,
    bool week = false,
    double? recipeScale,
  }) async {
    final api = ref.read(apiServiceProvider);
    final hasRecipe = recipeId != null && recipeId.isNotEmpty;
    final created = await api.createMealplanEntry(MealplanEntryCreate(
      date: date,
      entryType: entryType,
      recipeId: hasRecipe ? recipeId : null,
      title: hasRecipe ? null : title,
      text: (text?.trim().isEmpty ?? true) ? null : text!.trim(),
      // Mealie ≥ 3.30: für die ganze Woche (date = Wochenbeginn).
      endDate: week ? weekEntryEndDate(date) : null,
      recipeScale: hasRecipe && recipeScale != null && recipeScale > 0
          ? recipeScale
          : null,
    ));
    // Server-Echo direkt lokal einfügen statt invalidateSelf: der Provider
    // ist jetzt Cache-first — ein invalidate zeigte erst wieder den ALTEN
    // Cache-Stand und der neue Eintrag käme sichtbar verzögert mit dem
    // Hintergrund-Abgleich nach.
    final flat = _flatten(state.valueOrNull)..add(created);
    state = AsyncData(_groupByDay(flat));
    await _persistState();
    // Mealie ≥ 3.32 schiebt beim Anlegen die Positionen der anderen Einträge
    // des Tages — die stimmen lokal erst nach einem Abgleich.
    if (created.position != null) unawaited(_refreshFromServer());
    return created;
  }

  /// Eintrag verschieben (Tag und/oder Mahlzeit). Optimistisch lokal,
  /// danach mit dem Server-Echo ersetzen; bei Fehler alter Stand zurück und
  /// Fehler weiterreichen (UI zeigt ihn).
  /// [week]: siehe [ApiService.updateMealplanEntry] — `true` macht daraus
  /// einen Wochen-Eintrag, `false` einen Tageseintrag, `null` lässt es.
  Future<void> moveEntry(MealplanEntry entry,
      {required String date, required String entryType, bool? week}) async {
    final before = state.valueOrNull;
    final beforeWeek = weekEntries;
    final asWeek = week ?? entry.isWeekEntry;
    final moved = MealplanEntry.fromJson({
      ...entry.toJson(),
      'date': date,
      'entryType': entryType,
      'endDate': asWeek ? weekEntryEndDate(date) : null,
    });
    List<MealplanEntry> replaced(MealplanEntry with_) => [
          for (final e in _flatten(state.valueOrNull))
            if (e.id == entry.id) with_ else e
        ];
    state = AsyncData(_groupByDay(replaced(moved)));
    try {
      final saved = await ref.read(apiServiceProvider).updateMealplanEntry(
          entry,
          date: date,
          entryType: entryType,
          week: week);
      state = AsyncData(_groupByDay(replaced(saved)));
      await _persistState();
      // Mealie ≥ 3.32 vergibt am Ziel eine neue Position und nummeriert den
      // alten Tag neu → abgleichen.
      if (saved.position != null) unawaited(_refreshFromServer());
    } catch (e) {
      weekEntries = beforeWeek;
      if (before != null) state = AsyncData(before);
      rethrow;
    }
  }

  /// Mealie ≥ 3.32: [dragged] auf den Platz von [target] ziehen (gleicher Tag
  /// bzw. gleiche Woche). Nach unten gezogen landet er hinter, nach oben vor
  /// [target]. Optimistisch lokal, danach PUT /reorder mit der kompletten
  /// Reihenfolge; bei Fehler alter Stand zurück. 409 → neu laden und
  /// [MealplanReorderConflict] werfen.
  Future<void> reorderOnto(MealplanEntry dragged, MealplanEntry target) async {
    final before = state.valueOrNull;
    final beforeWeek = weekEntries;
    final List<MealplanEntry> bucket;
    if (target.isWeekEntry) {
      bucket = [
        for (final e in weekEntries)
          if (e.date == target.date) e
      ];
      mergeSort(bucket, compare: compareMealplanEntries);
    } else {
      final day = DateTime.tryParse(target.date);
      if (day == null) return;
      bucket = [...?before?[startOfDay(day)]];
    }
    final from = bucket.indexWhere((e) => e.id == dragged.id);
    final to = bucket.indexWhere((e) => e.id == target.id);
    if (from < 0 || to < 0 || from == to) return;
    bucket.insert(to, bucket.removeAt(from));
    final ids = [for (final e in bucket) int.tryParse(e.id)];
    if (ids.contains(null)) return;

    final positions = {for (var i = 0; i < bucket.length; i++) bucket[i].id: i};
    state = AsyncData(_groupByDay([
      for (final e in _flatten(before))
        if (positions.containsKey(e.id))
          MealplanEntry.fromJson({...e.toJson(), 'position': positions[e.id]})
        else
          e
    ]));
    try {
      await ref.read(apiServiceProvider).reorderMealplanEntries([
        {
          'date': target.date,
          if (target.isWeekEntry) 'endDate': target.endDate,
          'entryIds': ids,
        }
      ]);
      await _persistState();
    } catch (e) {
      weekEntries = beforeWeek;
      if (before != null) state = AsyncData(before);
      if (e is DioException && e.response?.statusCode == 409) {
        unawaited(_refreshFromServer());
        throw const MealplanReorderConflict();
      }
      rethrow;
    }
  }

  /// Portionen-Faktor eines Eintrags setzen (Mealie ≥ 3.29) — optimistisch
  /// wie [moveEntry], das Rezept selbst bleibt unverändert.
  Future<void> setRecipeScale(MealplanEntry entry, double scale) async {
    final before = state.valueOrNull;
    final beforeWeek = weekEntries;
    List<MealplanEntry> replaced(MealplanEntry with_) => [
          for (final e in _flatten(state.valueOrNull))
            if (e.id == entry.id) with_ else e
        ];
    state = AsyncData(_groupByDay(replaced(
        MealplanEntry.fromJson({...entry.toJson(), 'recipeScale': scale}))));
    try {
      final saved = await ref.read(apiServiceProvider).updateMealplanEntry(
          entry,
          date: entry.date,
          entryType: entry.entryType,
          recipeScale: scale);
      state = AsyncData(_groupByDay(replaced(saved)));
      await _persistState();
    } catch (e) {
      weekEntries = beforeWeek;
      if (before != null) state = AsyncData(before);
      rethrow;
    }
  }

  /// Titel (nur Notiz-Einträge) und Notiz eines Eintrags ändern (Issue
  /// #41) — optimistisch wie [moveEntry].
  Future<void> editEntry(MealplanEntry entry,
      {required String title, required String text}) async {
    final before = state.valueOrNull;
    final beforeWeek = weekEntries;
    List<MealplanEntry> replaced(MealplanEntry with_) => [
          for (final e in _flatten(state.valueOrNull))
            if (e.id == entry.id) with_ else e
        ];
    state = AsyncData(_groupByDay(replaced(MealplanEntry.fromJson(
        {...entry.toJson(), 'title': title, 'text': text}))));
    try {
      final saved = await ref.read(apiServiceProvider).updateMealplanEntry(
          entry,
          date: entry.date,
          entryType: entry.entryType,
          title: title,
          text: text);
      state = AsyncData(_groupByDay(replaced(saved)));
      await _persistState();
    } catch (e) {
      weekEntries = beforeWeek;
      if (before != null) state = AsyncData(before);
      rethrow;
    }
  }

  // mirrors iOS removeMeal(_:)
  Future<void> deleteEntry(String id) async {
    // optimistic local removal
    final current = state.valueOrNull;
    final currentWeek = weekEntries;
    weekEntries = [
      for (final e in weekEntries)
        if (e.id != id) e
    ];
    if (current != null) {
      final updated = <DateTime, List<MealplanEntry>>{};
      current.forEach((day, list) {
        final filtered = list.where((e) => e.id != id).toList();
        if (filtered.isNotEmpty) updated[day] = filtered;
      });
      state = AsyncData(updated);
    }
    try {
      await ref.read(apiServiceProvider).deleteMealplanEntry(id);
      await _persistState();
    } catch (e) {
      // Wie moveEntry: scheitert der Server (offline, kein Recht), den
      // Eintrag zurückholen — sonst fehlte er lokal und tauchte beim
      // nächsten Abgleich kommentarlos wieder auf.
      weekEntries = currentWeek;
      if (current != null) state = AsyncData(current);
      rethrow;
    }
  }

  // mirrors iOS refresh() → fetchMealplanAsync(): die alte Liste bleibt
  // während des Reloads sichtbar (kein AsyncLoading), und bei Fehler wird
  // der vorherige state beibehalten.
  Future<void> refresh() async {
    try {
      final api = ref.read(apiServiceProvider);
      final entries = await api.fetchAllMealplanEntries();
      await LocalCache.saveMealplanEntries(entries);
      _lastSig = _signature(entries);
      state = AsyncData(_groupByDay(entries));
    } catch (_) {
      // bewusst leer — alte Daten behalten, mirror Swift.
    }
  }
}

// ---------------------------------------------------------------------------
// Derived: entries for the currently viewed week, grouped by day
// ---------------------------------------------------------------------------

final currentWeekEntriesProvider =
    Provider<Map<DateTime, List<MealplanEntry>>>((ref) {
  final all = ref.watch(mealplanProvider).valueOrNull ?? {};
  final weekStart = ref.watch(currentWeekStartProvider);
  final weekStartDay = startOfDay(weekStart);
  final weekEndExclusive = addDays(weekStartDay, 7);

  final result = <DateTime, List<MealplanEntry>>{};
  all.forEach((day, entries) {
    if (!day.isBefore(weekStartDay) && day.isBefore(weekEndExclusive)) {
      result[day] = entries;
    }
  });
  return result;
});

// ---------------------------------------------------------------------------
// Derived: available OTHER weeks that have entries — mirrors getAvailableWeeks()
// ---------------------------------------------------------------------------

class WeekInfo {
  final DateTime weekStart;
  final int count;
  const WeekInfo({required this.weekStart, required this.count});
}

final otherWeeksProvider = Provider<List<WeekInfo>>((ref) {
  final all = ref.watch(mealplanProvider).valueOrNull ?? {};
  final currentWeekStart = startOfDay(ref.watch(currentWeekStartProvider));
  final firstWeekday = ref.watch(weekStartWeekdayProvider);

  // collect distinct week-starts (excluding current week) with counts
  final weekCounts = <DateTime, int>{};
  all.forEach((day, entries) {
    final ws = startOfWeek(day, firstWeekday);
    if (ws == currentWeekStart) return;
    weekCounts[ws] = (weekCounts[ws] ?? 0) + entries.length;
  });

  final list = weekCounts.entries
      .map((e) => WeekInfo(weekStart: e.key, count: e.value))
      .toList()
    ..sort((a, b) => a.weekStart.compareTo(b.weekStart));
  return list;
});
