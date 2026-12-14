import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/cached_json_list.dart';

/// Mealie-Version „v3.28.0" / „3.28.0-beta" → (3, 28); unbekannt → null.
(int, int)? parseMealieVersion(String? v) {
  final m = RegExp(r'(\d+)\.(\d+)').firstMatch(v ?? '');
  if (m == null) return null;
  return (int.parse(m.group(1)!), int.parse(m.group(2)!));
}

/// Ist [version] mindestens [major].[minor]? Unbekannt → false.
bool mealieVersionAtLeast(String? version, int major, int minor) {
  final v = parseMealieVersion(version);
  if (v == null) return false;
  return v.$1 > major || (v.$1 == major && v.$2 >= minor);
}

/// Version des verbundenen Servers (aus /api/app/about, cache-first).
final serverVersionProvider = Provider<String?>((ref) {
  final info = ref.watch(serverInfoProvider).valueOrNull;
  if (info == null || info.isEmpty) return null;
  return info.first['version']?.toString();
});

/// Mealie ≥ 3.29: Mahlzeitplan-Portionen (`recipeScale`), Kalender-Abo
/// (iCal), Zeit-Filter (`total_time_seconds`), Video-/Audio-Anhänge.
final mealie329Provider = Provider<bool>(
    (ref) => mealieVersionAtLeast(ref.watch(serverVersionProvider), 3, 29));

/// Mealie ≥ 3.30: Wochen-Einträge im Essensplan (`endDate`), Dauer pro
/// Schritt (`durationSeconds`), eigene KI-Anweisungen, Kalender-Abo-Vorlagen,
/// strengere Rechte (Einheiten/Utensilien/Bezeichnungen/Rezept-Aktionen →
/// „Organisieren“, Webhooks/Benachrichtigungen → „Haushalt verwalten“).
final mealie330Provider = Provider<bool>(
    (ref) => mealieVersionAtLeast(ref.watch(serverVersionProvider), 3, 30));

/// Mealie ≥ 3.31: PDF-Export vom Server (Rezept und ganzes Kochbuch),
/// befristeter Freigabe-Link als Platzhalter in Rezept-Aktionen, Markdown in
/// Kochbuch-Beschreibungen, Upload-Limit (HTTP 413); `cookTime` entfällt aus
/// den Rezept-Antworten (nur noch `performTime`).
final mealie331Provider = Provider<bool>(
    (ref) => mealieVersionAtLeast(ref.watch(serverVersionProvider), 3, 31));

/// Mealie ≥ 3.32: KI-Import nimmt Dokumente direkt an (`documents`: PDF,
/// Word, ODT, RTF, TXT, Markdown, HTML — der Server liest den Text bzw. bei
/// Scans die eingebetteten Seitenbilder), Essensplan-Einträge haben eine
/// gespeicherte Reihenfolge (`position`, PUT /households/mealplans/reorder),
/// Gruppen-Einstellung „Nicht-KI-Importe mit KI anreichern".
final mealie332Provider = Provider<bool>(
    (ref) => mealieVersionAtLeast(ref.watch(serverVersionProvider), 3, 32));

/// Mealie ≥ 3.33: Rezept-Suche ohne Auswahl nutzt die vorrätigen
/// Lebensmittel des Haushalts; „Zuletzt gekocht" lässt sich von Hand setzen
/// und löschen (PATCH …/last-made mit `timestamp: null`).
final mealie333Provider = Provider<bool>(
    (ref) => mealieVersionAtLeast(ref.watch(serverVersionProvider), 3, 33));
