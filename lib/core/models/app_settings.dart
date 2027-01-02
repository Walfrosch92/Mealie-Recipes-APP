// Pure data model for app settings — no SharedPreferences logic here.
// Persistence is handled by SettingsRepository in core/providers/.

import 'shopping_reminder_location.dart';

class AppSettings {
  /// Adresse, über die die App GERADE mit Mealie spricht — alle API-, Bild-
  /// und Link-Aufrufe lesen dieses Feld. Normalerweise die eingetragene
  /// Server-Adresse; ist eine WLAN-Adresse eingerichtet und das Handy im
  /// hinterlegten WLAN, setzt der [SettingsNotifier] hier die WLAN-Adresse
  /// ein (nur im Speicher, gespeichert wird immer [primaryServerUrl]).
  final String serverUrl;

  /// Die vom Nutzer eingetragene (Standard-)Adresse, falls [serverUrl] gerade
  /// auf die WLAN-Adresse umgestellt ist. Leer = identisch mit [serverUrl].
  /// Nicht direkt lesen, sondern über [primaryServerUrl].
  final String standardServerUrl;

  /// Alternative Adresse desselben Servers für zu Hause, z. B.
  /// `http://192.168.1.10:9000` — gilt, solange das Handy mit [wifiSsid]
  /// verbunden ist. Leer = keine Umschaltung.
  final String wifiServerUrl;

  /// Name (SSID) des WLANs, in dem [wifiServerUrl] gilt.
  final String wifiSsid;
  final String apiToken;
  final String householdId;
  final String shoppingListId;

  /// ID eines von der App per Benutzer/Passwort-Login SELBST erzeugten
  /// API-Tokens (POST /api/users/api-tokens) — leer, wenn `apiToken` manuell
  /// eingegeben wurde. Erlaubt Aufräumen beim Reset (DELETE .../{id}), damit
  /// sich im Mealie-Profil nicht bei jedem Reset+Neu-Login ein weiteres
  /// Token ansammelt.
  final String generatedApiTokenId;

  /// "v2" or "v3"
  final String apiVersion;

  final String selectedLanguage; // e.g. "en", "de"

  /// Zielsprache des KI-Rezeptimports (Mealie `translateLanguage`).
  /// LEER = der App-Sprache folgen — so bleibt der Standard automatisch
  /// richtig, wenn der Nutzer später die App-Sprache wechselt. Ein bewusst
  /// gewählter Wert (z. B. „uk", weil die Oberfläche das nicht anbietet)
  /// bleibt dagegen bestehen. Auflösung über [effectiveImportLanguage].
  final String importLanguage;

  /// Einheiten der Rezeptanzeige (Issue #50, wie Mealie-Web „Einheiten"):
  /// '' = wie angegeben (Default), 'metric' oder 'us' (= „Imperial").
  /// Gerätelokal wie in Mealie (dort pro Browser, nicht am Konto).
  final String unitSystem;

  /// KI-Import: Rezept in [effectiveImportLanguage] übersetzen lassen. Aus =
  /// `translateLanguage` wird nicht mitgeschickt, Mealie spart sich den
  /// Übersetzungs-KI-Aufruf (#45).
  final bool importTranslate;

  /// KI-Import: Schlagworte/Kategorien/Utensilien. 'create' = zuordnen und
  /// fehlende anlegen, 'existing' = nur vorhandene zuordnen, 'none' = keine
  /// (Mealie ordnet trotzdem zu, die App entfernt sie danach wieder — die
  /// API kennt keinen Schalter, der den Schritt ganz abstellt) (#45).
  final String importOrganizers;

  /// Foto/PDF-Import über /create/ai/stream (Live-Fortschritt, Verbindung
  /// bleibt offen). Aus = wie bisher eine Anfrage an /create/ai.
  final bool importStreamPhotos;

  /// Video-Links (Instagram, TikTok, YouTube …) automatisch mit KI
  /// importieren (`/create/ai/stream`: gründlich, mehrere KI-Schritte inkl.
  /// Übersetzung/Kategorien) oder schnell über `/create/url` (Mealie
  /// transkribiert und baut das Rezept mit EINER KI-Anfrage, Issue #45).
  /// Legt nur die Vorbelegung des KI-Schalters fest.
  final bool importVideoAi;

  /// Nach einem Import (Link, Foto/PDF, Einfügen) direkt den Editor mit dem
  /// Zutaten-Parser öffnen, sofern ungeparste Zutaten da sind — wie Mealies
  /// „Zutaten nach dem Import parsen" (dort ebenfalls Standard AN). Der
  /// KI-Import legt Zutaten nur als Text (Notiz) an.
  final bool importParseAfter;

  /// Voreinstellung des KI-Imports (Zahnrad, #45): 'fast' (so wenig
  /// KI-Schritte wie möglich), 'thorough' (voller KI-Import, Standard) oder
  /// 'custom' (die einzelnen Schalter oben gelten). Die Rohwerte
  /// importTranslate/-Organizers/-VideoAi/-StreamPhotos sind nur bei
  /// 'custom' wirksam — gelesen wird immer über die `use…`-Getter.
  final String importPreset;
  final bool showRecipeImages;

  /// Tablets im Querformat: Seitenleiste links statt Tab-Leiste unten.
  final bool tabletSidebar;
  final bool enableLogging;
  final bool isBiometricLockEnabled;
  final bool enableCriticalAlerts;
  final bool sendOptionalHeaders;

  final String optionalHeaderKey1;
  final String optionalHeaderValue1;
  final String optionalHeaderKey2;
  final String optionalHeaderValue2;
  final String optionalHeaderKey3;
  final String optionalHeaderValue3;

  final List<String> collapsedShoppingCategories;

  /// User-defined order of shopping categories (by label name). Categories not
  /// present here fall back to the server label order.
  final List<String> shoppingCategoryOrder;

  /// User-defined order of the home quick-access tiles (by stable key, e.g.
  /// "recipes"/"shopping"/…). Empty → default order.
  final List<String> quickAccessOrder;

  /// ALT (bis 2026-09-28): aus „Weiteres" zusätzlich angepinnte Kacheln.
  /// Nur noch für die einmalige Übernahme in [homeTiles] gelesen.
  final List<String> homePinnedTiles;

  /// Kacheln auf dem Startbildschirm (Keys wie 'recipes', 'tools' …), per
  /// Pin in „Weiteres" gewählt. `null` = noch nie geändert → Standard-Set
  /// (siehe `effectiveHomeTiles` im Home-Screen). „Weiteres" selbst ist
  /// immer da und zählt zur Obergrenze von 8.
  final List<String>? homeTiles;

  /// Eigene Reihenfolge der Kacheln in „Weiteres" (Ziehen).
  final List<String> moreTilesOrder;

  /// App-Theme: 'system' (Default), 'light' oder 'dark'.
  final String themeMode;

  /// Akzentfarbe (AppAccent.id), Standard 'orange'.
  final String accentColor;

  /// Schriftgröße der ganzen App als Faktor auf die Systemschrift
  /// (1.0 = bisherige Größe, Standard). Siehe [kTextScaleOptions].
  final double textScale;

  /// Zutaten mit exakter Rezeptmenge zur Einkaufsliste hinzufügen
  /// (z. B. „200 g Butter") statt als 1x ganze Einheit („1 Butter").
  final bool addExactQuantities;

  /// Lets the user skip the server connection in setup and use the app
  /// purely for offline / peer-to-peer features (e.g. joining a Cook Friends
  /// session). Treated like `isConfigured` by the setup redirect.
  final bool isGuestMode;

  /// "Erinnere mich zum Einkaufen" (Issue #29): Geofence-Erinnerung an bis zu
  /// 3 gespeicherten Standorten (z. B. Supermärkte). Benachrichtigt nur, wenn
  /// die Einkaufsliste offene Artikel hat — auch bei komplett geschlossener
  /// App (native Geofences, siehe ShoppingReminderBridge).
  final bool remindToShopEnabled;
  final List<ShoppingReminderLocation> shoppingReminderLocations;

  /// Alle Rezeptbilder dauerhaft aufs Gerät laden (RecipeImageStore), damit
  /// sie offline angezeigt werden. Standard AUS: bei großen Bibliotheken
  /// sind das schnell mehrere hundert MB.
  final bool offlineRecipeImages;

  /// Würfel im Mahlzeitenplan: pro Mahlzeit ('breakfast'/'lunch'/'dinner')
  /// die gewählten Kategorien und Schlagworte als `c:<id>` bzw. `t:<id>`.
  /// Leer = automatische Stichwort-Erkennung wie bisher. Nur lokal (Mealie
  /// hat dafür kein Feld).
  final Map<String, List<String>> mealDiceFilters;

  /// „Nicht mehr anzeigen" für den Hinweis zur automatischen Auswahl.
  final bool hideMealDiceAutoHint;

  /// Welches System der Würfel im Mahlzeitenplan nutzt: `false` = App-
  /// Auswahl (Zahnrad-Kategorien/Schlagworte, sonst Stichwörter), `true` =
  /// Mealie-Regeln des Haushalts (wie der Zufallsknopf der Webapp).
  final bool mealDiceUseMealieRules;

  const AppSettings({
    this.serverUrl = '',
    this.standardServerUrl = '',
    this.wifiServerUrl = '',
    this.wifiSsid = '',
    this.apiToken = '',
    this.householdId = 'Family',
    this.shoppingListId = '',
    this.generatedApiTokenId = '',
    this.apiVersion = 'v2',
    this.selectedLanguage = 'en',
    this.importLanguage = '',
    this.unitSystem = '',
    this.importTranslate = true,
    this.importOrganizers = 'create',
    this.importStreamPhotos = true,
    this.importVideoAi = true,
    this.importParseAfter = true,
    this.importPreset = 'thorough',
    this.showRecipeImages = true,
    this.tabletSidebar = true,
    this.enableLogging = false,
    this.isBiometricLockEnabled = false,
    this.enableCriticalAlerts = false,
    this.sendOptionalHeaders = false,
    this.optionalHeaderKey1 = '',
    this.optionalHeaderValue1 = '',
    this.optionalHeaderKey2 = '',
    this.optionalHeaderValue2 = '',
    this.optionalHeaderKey3 = '',
    this.optionalHeaderValue3 = '',
    this.collapsedShoppingCategories = const [],
    this.shoppingCategoryOrder = const [],
    this.quickAccessOrder = const [],
    this.homePinnedTiles = const [],
    this.homeTiles,
    this.moreTilesOrder = const [],
    this.themeMode = 'system',
    this.accentColor = 'orange',
    this.textScale = 1.0,
    this.addExactQuantities = false,
    this.isGuestMode = false,
    this.remindToShopEnabled = false,
    this.shoppingReminderLocations = const [],
    this.offlineRecipeImages = false,
    this.mealDiceFilters = const {},
    this.hideMealDiceAutoHint = false,
    this.mealDiceUseMealieRules = false,
  });

  /// Sprache, in der importierte Rezepte ankommen sollen — der explizit
  /// gewählte Wert, sonst die App-Sprache.
  /// App-Sprache „fr_CA" geht als „fr-CA" an Mealie (Schreibweise der
  /// Import-Sprachliste).
  String get effectiveImportLanguage => importLanguage.isEmpty
      ? selectedLanguage.replaceAll('_', '-')
      : importLanguage;

  /// `translateLanguage` für den KI-Import, `null` wenn nicht übersetzt
  /// werden soll.
  String? get importTranslateLanguage =>
      useImportTranslate ? effectiveImportLanguage : null;

  // ── Wirksame Import-Optionen je Voreinstellung ──────────────────────────
  // Schnell: Video-Links über /create/url (EINE KI-Anfrage), keine
  // Übersetzung, nur vorhandene Kategorien/Tags (der Zuordnungs-Schritt
  // selbst lässt sich über die API nicht abstellen, legt so aber nichts an).
  // Gründlich: voller KI-Import inkl. Übersetzung und neuen Kategorien/Tags.

  bool get useImportTranslate => switch (importPreset) {
        'fast' => false,
        'custom' => importTranslate,
        _ => true,
      };

  String get useImportOrganizers => switch (importPreset) {
        'fast' => 'existing',
        'custom' => importOrganizers,
        _ => 'create',
      };

  bool get useImportVideoAi => switch (importPreset) {
        'fast' => false,
        'custom' => importVideoAi,
        _ => true,
      };

  /// Foto/PDF mit Live-Fortschritt — kostet keine Zeit, daher in beiden
  /// Voreinstellungen an; abschaltbar nur unter „Individuell".
  bool get useImportStreamPhotos =>
      importPreset == 'custom' ? importStreamPhotos : true;

  bool get isConfigured => serverUrl.isNotEmpty && apiToken.isNotEmpty;

  /// Eingetragene Server-Adresse (unabhängig von der WLAN-Umschaltung) —
  /// das, was gespeichert und in den Einstellungen angezeigt wird.
  String get primaryServerUrl =>
      standardServerUrl.isNotEmpty ? standardServerUrl : serverUrl;

  /// WLAN-Umschaltung vollständig eingerichtet?
  bool get hasWifiServer => wifiServerUrl.isNotEmpty && wifiSsid.isNotEmpty;

  /// Läuft die App gerade über die WLAN-Adresse?
  bool get usingWifiServer =>
      hasWifiServer &&
      serverUrl == wifiServerUrl &&
      serverUrl != primaryServerUrl;

  /// Welche Adresse gilt für das WLAN [ssid] (`null` = kein/unbekanntes WLAN)?
  String serverUrlForSsid(String? ssid) =>
      hasWifiServer && ssid != null && ssid == wifiSsid
          ? wifiServerUrl
          : primaryServerUrl;
  bool get setupComplete => isConfigured || isGuestMode;

  Map<String, String> get optionalHeaders {
    final headers = <String, String>{};
    if (!sendOptionalHeaders) return headers;
    if (optionalHeaderKey1.isNotEmpty) {
      headers[optionalHeaderKey1] = optionalHeaderValue1;
    }
    if (optionalHeaderKey2.isNotEmpty) {
      headers[optionalHeaderKey2] = optionalHeaderValue2;
    }
    if (optionalHeaderKey3.isNotEmpty) {
      headers[optionalHeaderKey3] = optionalHeaderValue3;
    }
    return headers;
  }

  /// [serverUrl] setzen heißt „Nutzer trägt eine neue Adresse ein" — die
  /// gilt dann auch als Standardadresse. Nur die WLAN-Umschaltung im
  /// [SettingsNotifier] gibt [standardServerUrl] ausdrücklich mit.
  AppSettings copyWith({
    String? serverUrl,
    String? standardServerUrl,
    String? wifiServerUrl,
    String? wifiSsid,
    String? apiToken,
    String? householdId,
    String? shoppingListId,
    String? generatedApiTokenId,
    String? apiVersion,
    String? selectedLanguage,
    String? importLanguage,
    String? unitSystem,
    bool? importTranslate,
    String? importOrganizers,
    bool? importStreamPhotos,
    bool? importVideoAi,
    bool? importParseAfter,
    String? importPreset,
    bool? showRecipeImages,
    bool? tabletSidebar,
    bool? enableLogging,
    bool? isBiometricLockEnabled,
    bool? enableCriticalAlerts,
    bool? sendOptionalHeaders,
    String? optionalHeaderKey1,
    String? optionalHeaderValue1,
    String? optionalHeaderKey2,
    String? optionalHeaderValue2,
    String? optionalHeaderKey3,
    String? optionalHeaderValue3,
    List<String>? collapsedShoppingCategories,
    List<String>? shoppingCategoryOrder,
    List<String>? quickAccessOrder,
    List<String>? homePinnedTiles,
    List<String>? homeTiles,
    List<String>? moreTilesOrder,
    String? themeMode,
    String? accentColor,
    double? textScale,
    bool? addExactQuantities,
    bool? isGuestMode,
    bool? remindToShopEnabled,
    List<ShoppingReminderLocation>? shoppingReminderLocations,
    bool? offlineRecipeImages,
    Map<String, List<String>>? mealDiceFilters,
    bool? hideMealDiceAutoHint,
    bool? mealDiceUseMealieRules,
  }) {
    return AppSettings(
      serverUrl: serverUrl ?? this.serverUrl,
      standardServerUrl: standardServerUrl ??
          (serverUrl != null ? '' : this.standardServerUrl),
      wifiServerUrl: wifiServerUrl ?? this.wifiServerUrl,
      wifiSsid: wifiSsid ?? this.wifiSsid,
      apiToken: apiToken ?? this.apiToken,
      householdId: householdId ?? this.householdId,
      shoppingListId: shoppingListId ?? this.shoppingListId,
      generatedApiTokenId: generatedApiTokenId ?? this.generatedApiTokenId,
      apiVersion: apiVersion ?? this.apiVersion,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      importLanguage: importLanguage ?? this.importLanguage,
      unitSystem: unitSystem ?? this.unitSystem,
      importTranslate: importTranslate ?? this.importTranslate,
      importOrganizers: importOrganizers ?? this.importOrganizers,
      importStreamPhotos: importStreamPhotos ?? this.importStreamPhotos,
      importVideoAi: importVideoAi ?? this.importVideoAi,
      importParseAfter: importParseAfter ?? this.importParseAfter,
      importPreset: importPreset ?? this.importPreset,
      showRecipeImages: showRecipeImages ?? this.showRecipeImages,
      tabletSidebar: tabletSidebar ?? this.tabletSidebar,
      enableLogging: enableLogging ?? this.enableLogging,
      isBiometricLockEnabled:
          isBiometricLockEnabled ?? this.isBiometricLockEnabled,
      enableCriticalAlerts: enableCriticalAlerts ?? this.enableCriticalAlerts,
      sendOptionalHeaders: sendOptionalHeaders ?? this.sendOptionalHeaders,
      optionalHeaderKey1: optionalHeaderKey1 ?? this.optionalHeaderKey1,
      optionalHeaderValue1: optionalHeaderValue1 ?? this.optionalHeaderValue1,
      optionalHeaderKey2: optionalHeaderKey2 ?? this.optionalHeaderKey2,
      optionalHeaderValue2: optionalHeaderValue2 ?? this.optionalHeaderValue2,
      optionalHeaderKey3: optionalHeaderKey3 ?? this.optionalHeaderKey3,
      optionalHeaderValue3: optionalHeaderValue3 ?? this.optionalHeaderValue3,
      collapsedShoppingCategories:
          collapsedShoppingCategories ?? this.collapsedShoppingCategories,
      shoppingCategoryOrder:
          shoppingCategoryOrder ?? this.shoppingCategoryOrder,
      quickAccessOrder: quickAccessOrder ?? this.quickAccessOrder,
      homePinnedTiles: homePinnedTiles ?? this.homePinnedTiles,
      homeTiles: homeTiles ?? this.homeTiles,
      moreTilesOrder: moreTilesOrder ?? this.moreTilesOrder,
      themeMode: themeMode ?? this.themeMode,
      accentColor: accentColor ?? this.accentColor,
      textScale: textScale ?? this.textScale,
      addExactQuantities: addExactQuantities ?? this.addExactQuantities,
      isGuestMode: isGuestMode ?? this.isGuestMode,
      remindToShopEnabled: remindToShopEnabled ?? this.remindToShopEnabled,
      shoppingReminderLocations:
          shoppingReminderLocations ?? this.shoppingReminderLocations,
      offlineRecipeImages: offlineRecipeImages ?? this.offlineRecipeImages,
      mealDiceFilters: mealDiceFilters ?? this.mealDiceFilters,
      hideMealDiceAutoHint: hideMealDiceAutoHint ?? this.hideMealDiceAutoHint,
      mealDiceUseMealieRules:
          mealDiceUseMealieRules ?? this.mealDiceUseMealieRules,
    );
  }
}
