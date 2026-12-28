import 'package:mealie_recipes/l10n/app_localizations.dart';

import '../../../core/api/api_service.dart';
import '../../../core/models/recipe_detail.dart';

// ---------------------------------------------------------------------------
// Rezept als Kopie in der EIGENEN Gruppe anlegen — gemeinsam genutzt von
// „Kochen mit Freunden" (Gast speichert das geteilte Rezept) und dem Import
// eines Mealie-Freigabe-Links aus einer anderen Gruppe/einem anderen Server.
//
// Zutaten gehen bewusst als reiner Text (Notiz) hinüber: Lebensmittel und
// Einheiten gehören zur Quell-Gruppe, ihre ids wären in der eigenen Gruppe
// ungültig. Strukturieren übernimmt danach der Zutaten-Parser.
// ---------------------------------------------------------------------------

/// Mealie-Freigabe-Link `{server}/g/{gruppe}/shared/r/{token}` (so erzeugt
/// ihn die App und die Webapp). [origin] = alles vor `/g/` (Server inkl.
/// evtl. Unterpfad).
class MealieShareLink {
  final String origin;
  final String token;
  const MealieShareLink(this.origin, this.token);
}

final _shareLinkRe = RegExp(
    r'^(https?://.+?)/g/[^/]+/shared/r/'
    r'([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})'
    r'/?(?:[?#].*)?$');

MealieShareLink? parseMealieShareLink(String url) {
  final m = _shareLinkRe.firstMatch(url.trim());
  if (m == null) return null;
  return MealieShareLink(m.group(1)!, m.group(2)!.toLowerCase());
}

/// Legt [src] als neues Rezept auf dem eigenen Server an (POST mit Name →
/// Slug, dann PATCH mit den Daten) und lädt optional das Bild hoch.
/// Schlägt der PATCH fehl, wird die leere Hülle wieder gelöscht. Das Bild
/// ist optional — scheitert es, bleibt das Rezept trotzdem gespeichert.
Future<RecipeDetail> saveRecipeCopy(
  ApiService api,
  RecipeDetail src,
  AppLocalizations l, {
  Future<List<int>> Function()? imageBytes,
}) async {
  final created = await api.createRecipe({'name': src.name});
  try {
    await api.updateRecipe(created.slug, recipeCopyPayload(created, src, l));
  } catch (_) {
    // Sonst sammeln sich bei jedem Fehlversuch Duplikate (Name (1),(2),…).
    try {
      await api.deleteRecipe(created.slug);
    } catch (_) {/* best-effort cleanup */}
    rethrow;
  }
  if (imageBytes != null) {
    try {
      final bytes = await imageBytes();
      if (bytes.isNotEmpty) {
        await api.uploadRecipeImageBytes(created.slug, bytes,
            extension: 'webp');
      }
    } catch (_) {/* Bild ist optional */}
  }
  return created;
}

/// Mealie-PATCH-Payload aus [src] — Format wie RecipeEditScreen (Note-
/// Zutaten mit disableAmount, Schritte als {text,title,summary,
/// ingredientReferences}, Zeiten als lesbarer Text in der App-Sprache).
/// [created] liefert id/slug des neuen Rezepts.
Map<String, dynamic> recipeCopyPayload(
    RecipeDetail created, RecipeDetail src, AppLocalizations l) {
  String minToStr(int? mins) {
    final m = mins ?? 0;
    if (m <= 0) return '';
    final h = m ~/ 60;
    final mm = m % 60;
    return [
      if (h > 0) l.durationHours(h),
      if (mm > 0) l.durationMinutes(mm),
    ].join(' ');
  }

  String fmtQty(double q) =>
      q == q.truncateToDouble() ? q.truncate().toString() : q.toString();

  final instructions = src.recipeInstructions
      .where((i) => i.text.trim().isNotEmpty)
      .map((i) => {
            'text': i.text.trim(),
            'title': (i.title?.trim().isEmpty ?? true) ? null : i.title!.trim(),
            'summary': i.heading,
            'ingredientReferences': <String>[],
          })
      .toList();

  final ingredients = src.recipeIngredient
      .map((ing) {
        final parts = <String>[];
        if ((ing.quantity ?? 0) > 0) parts.add(fmtQty(ing.quantity!));
        if (ing.unit?.name?.isNotEmpty == true) parts.add(ing.unit!.name!);
        if (ing.food?.name?.isNotEmpty == true) {
          parts.add(ing.food!.name!);
        } else if (ing.referencedRecipe != null) {
          // Das Unterrezept liegt in der Quell-Gruppe; als Text mitnehmen.
          parts.add(ing.referencedRecipe!.name);
        }
        if (ing.note?.isNotEmpty == true) parts.add(ing.note!);
        return <String, dynamic>{
          'note': parts.join(' ').trim(),
          'disableAmount': true,
          'quantity': 0,
          'unit': null,
          'food': null,
          // Abschnitt („Knusperboden" …) mitnehmen, sonst geht die
          // Gruppierung beim Speichern verloren.
          'title': ing.sectionTitle,
        };
      })
      .where((m) => (m['note'] as String).isNotEmpty || m['title'] != null)
      .toList();

  final prep = minToStr(src.prepTime);
  final perform = minToStr(src.cookTime);
  final total = minToStr(src.totalTime);

  return <String, dynamic>{
    'id': created.id,
    'slug': created.slug,
    'name': src.name,
    'description':
        (src.description?.isNotEmpty ?? false) ? src.description : null,
    if (prep.isNotEmpty) 'prepTime': prep,
    if (perform.isNotEmpty) 'performTime': perform,
    if (total.isNotEmpty) 'totalTime': total,
    if (src.recipeYield?.isNotEmpty ?? false) 'recipeYield': src.recipeYield,
    'recipeInstructions': instructions,
    'recipeIngredient': ingredients,
    // Mealie verlangt bei jedem Note-Eintrag das Pflichtfeld `title` — fehlt
    // es, antwortet der Server mit 422 (loc: [notes, n, title]).
    if (src.notes.isNotEmpty)
      'notes': src.notes.map((n) => {'title': n.title, 'text': n.text}).toList(),
  };
}
