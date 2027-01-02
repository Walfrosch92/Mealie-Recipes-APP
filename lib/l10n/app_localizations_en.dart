// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get endCookingMode => 'End cooking mode';

  @override
  String get endCookingModeConfirm => 'Do you really want to end cooking mode?';

  @override
  String endCookingModeConfirmAll(int count) {
    return 'This will end all $count recipes in cooking mode. Continue?';
  }

  @override
  String get addTimer => 'Add timer';

  @override
  String get recipeFinished => 'Your dish is ready.';

  @override
  String get bonAppetit => 'Enjoy your meal!';

  @override
  String get prepareIngredients => 'Please prepare the following ingredients';

  @override
  String prepareIngredientsFor(String servings) {
    return 'Please prepare the following ingredients for $servings servings';
  }

  @override
  String get next => 'Next';

  @override
  String get navHome => 'Home';

  @override
  String get homeCookToday => 'Cook today';

  @override
  String get homeSuggestion => 'Suggestion';

  @override
  String get homeQuickAccess => 'Quick access';

  @override
  String get homePlanned => 'Planned';

  @override
  String get favorite => 'Favorite';

  @override
  String get navSettings => 'Settings';

  @override
  String homeWelcomeName(Object name) {
    return 'Welcome $name,';
  }

  @override
  String get homeWelcomeApp => 'to Mealie Recipes 👋';

  @override
  String get theme => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get accentColor => 'Accent color';

  @override
  String get textSize => 'Text size';

  @override
  String get textSizeDefault => 'Default';

  @override
  String accentColorName(String color) {
    String _temp0 = intl.Intl.selectLogic(
      color,
      {
        'red': 'Red',
        'pink': 'Pink',
        'purple': 'Purple',
        'blue': 'Blue',
        'teal': 'Teal',
        'green': 'Green',
        'graphite': 'Graphite',
        'custom': 'Custom color',
        'other': 'Orange',
      },
    );
    return '$_temp0';
  }

  @override
  String get accentCustomHue => 'Hue';

  @override
  String get accentCustomSaturation => 'Saturation';

  @override
  String get accentCustomHint =>
      'Brightness is adjusted automatically so text stays readable.';

  @override
  String get recipes => 'Recipes';

  @override
  String get shoppingList => '🛒 Shopping List';

  @override
  String get mealplan => 'Meal Plan';

  @override
  String get settings => '⚙️ Settings';

  @override
  String get searchRecipe => 'Search recipe...';

  @override
  String get loadingRecipe => 'Loading recipe...';

  @override
  String get errorLoadingRecipe => 'Could not load recipe.';

  @override
  String get noRecipesForCategory => 'No recipes for this filter.';

  @override
  String get resetFilter => 'Reset filter';

  @override
  String get allCategories => 'All categories';

  @override
  String get all => 'All';

  @override
  String get sortRecipes => 'Sort recipes';

  @override
  String get refreshRecipes => 'Refresh';

  @override
  String get sortNameAZ => 'Name A–Z';

  @override
  String get sortNameZA => 'Name Z–A';

  @override
  String get sortDateNewest => 'Newest first';

  @override
  String get sortDateOldest => 'Oldest first';

  @override
  String get sortPrepTimeShort => 'Shortest prep time';

  @override
  String get sortPrepTimeLong => 'Longest prep time';

  @override
  String get sortRatingHighest => 'Highest rating';

  @override
  String get sortRatingLowest => 'Lowest rating';

  @override
  String get details => 'Details';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get instructions => 'Instructions';

  @override
  String get tags => 'Tags';

  @override
  String get notes => 'Notes';

  @override
  String get addNote => 'Add note';

  @override
  String get editNote => 'Edit note';

  @override
  String get noteTitleHint => 'Title (optional)';

  @override
  String get noteTextHint => 'Note text';

  @override
  String get deleteNoteTitle => 'Delete note?';

  @override
  String get deleteNoteMessage => 'This note will be permanently deleted.';

  @override
  String get servings => 'Servings';

  @override
  String get planMeal => 'Plan Meal';

  @override
  String get addAllIngredients => 'Add all ingredients';

  @override
  String get addSelectedIngredients => 'Add selected ingredients';

  @override
  String get addIngredientsMessage =>
      'The ingredients have been added to your shopping list.';

  @override
  String addIngredientsFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients could not be added.',
      one: '1 ingredient could not be added.',
    );
    return '$_temp0';
  }

  @override
  String get cookbooks => 'Cookbooks';

  @override
  String get cookbooksEmpty =>
      'No cookbooks yet. Tap “+” in the top right to create one.';

  @override
  String get cookbookNoMatches => 'No recipes match this filter.';

  @override
  String get cookbookCreateTitle => 'Create cookbook';

  @override
  String get cookbookEditTitle => 'Edit cookbook';

  @override
  String get cookbookNameLabel => 'Cookbook name';

  @override
  String get cookbookFilterSectionTitle => 'Automatically add recipes';

  @override
  String get cookbookFieldTools => 'Tools';

  @override
  String get cookbookFieldUsers => 'Users';

  @override
  String get cookbookOpIsOneOf => 'is one of';

  @override
  String get cookbookOpIsNotOneOf => 'is not one of';

  @override
  String get cookbookOpContainsAll => 'contains all';

  @override
  String get cookbookSelectValues => 'Select values';

  @override
  String get cookbookFilterOptionsUnavailable => 'No options available';

  @override
  String get cookbookAddFilterField => 'Add field';

  @override
  String get cookbookPublicLabel => 'Public cookbook';

  @override
  String get cookbookPublicSubtitle =>
      'Visible to other households on the server';

  @override
  String get cookbookRawModeEnter => 'Edit as text';

  @override
  String get cookbookRawModeExit => 'Back to builder';

  @override
  String get cookbookRawModeHint =>
      'This app\'s expert mode: edits the filter directly as text. Useful when an existing filter couldn\'t be broken down into simple rows.';

  @override
  String get cookbookRawModeUnparseable =>
      'This text doesn\'t match the simple row format — it stays as text.';

  @override
  String get saveFailed => 'Save failed';

  @override
  String get search => 'Search';

  @override
  String get apply => 'Apply';

  @override
  String get setupCachingTitle => 'Loading your recipes';

  @override
  String get setupCachingSubtitle =>
      'Your recipes are being prepared for offline use. Depending on how many you have, this can take a moment.';

  @override
  String get setupCachingDone => 'All set!';

  @override
  String get setupTipsHeader => 'Did you know?';

  @override
  String get setupFinish => 'Let\'s go';

  @override
  String get setupSkipCaching => 'Continue in the background';

  @override
  String get setupTip1 =>
      'You can import recipes from a link, photo or PDF — via the Import tile on the home screen.';

  @override
  String get setupTip2 =>
      'Cooking mode keeps the screen awake, guides you step by step and automatically detects timers in the text.';

  @override
  String get setupTip3 =>
      'The shopping list works offline too — changes sync automatically once the server is reachable.';

  @override
  String get setupTip4 =>
      'Long-press a tile on the home screen to rearrange your quick access.';

  @override
  String get setupTip5 =>
      'Find your Mealie cookbooks via the Cookbooks tile — including offline support.';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get save => 'Save';

  @override
  String get done => 'Done';

  @override
  String get close => 'Close';

  @override
  String get add => 'Add';

  @override
  String get send => 'Send';

  @override
  String get retry => 'Retry';

  @override
  String get confirmDeleteTitle => 'Delete recipe?';

  @override
  String get confirmDeleteMessage => 'This action cannot be undone.';

  @override
  String get sendToDevice => 'Send to device';

  @override
  String get timerFinished => 'Timer finished!';

  @override
  String get timer => 'Timer';

  @override
  String get newTimer => 'New Timer';

  @override
  String get timerNamePlaceholder => 'Timer name';

  @override
  String get durationLabel => 'Duration';

  @override
  String get start => 'Start';

  @override
  String get stop => 'Stop';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get finished => 'Finished!';

  @override
  String stepNumber(int number) {
    return 'Step $number';
  }

  @override
  String get minAbbreviation => 'min';

  @override
  String get cookingMode => 'Cooking Mode';

  @override
  String get endAll => 'End all';

  @override
  String get end => 'End';

  @override
  String get noActiveTimers => 'No active timers';

  @override
  String get noActiveRecipes => 'No active recipes';

  @override
  String get startRecipeToCook =>
      'Open a recipe and tap the cooking mode button to start.';

  @override
  String get browseRecipes => 'Browse recipes';

  @override
  String get cookFriends => 'Cook with Friends';

  @override
  String get cookingModeAddRecipe => 'Add recipe';

  @override
  String get cookingModeAddRecipeSearchHint => 'Search recipes';

  @override
  String get cookFriendsCode => 'Session code';

  @override
  String get cookFriendsJoin => 'Join session';

  @override
  String get cookFriendsHost => 'Host session';

  @override
  String get cookFriendsHostNotFound =>
      'Host not found. Make sure both devices are on the same Wi-Fi and local network access is allowed.';

  @override
  String get cookFriendsConnectionFailed =>
      'Connection failed. Please try again.';

  @override
  String get cookFriendsEnterCode => 'Enter code';

  @override
  String cookFriendsConnected(int count) {
    return 'Connected: $count guests';
  }

  @override
  String get joinSession => 'Join session';

  @override
  String get hostEndedSessionMessage =>
      'The host has ended the cooking session.';

  @override
  String get addItem => 'Add item';

  @override
  String get itemNote => 'Item name';

  @override
  String get unlabeledCategory => 'Unlabeled';

  @override
  String get archivedLists => '📦 Archived purchases';

  @override
  String get postimportAction => 'After import';

  @override
  String get postimportHint =>
      'Choose what should happen in the source app (Reminders / Google Tasks) with the imported entries.';

  @override
  String get postimportLeave => 'Just add';

  @override
  String get postimportComplete => 'Check off';

  @override
  String get postimportCompleteDelete => 'Check off & delete';

  @override
  String get postimportFailed =>
      'Post-processing in the source app failed. The items were still added to Mealie.';

  @override
  String get syncChangesTitle => 'Sync changes';

  @override
  String get syncSectionChecked => 'Checked';

  @override
  String get syncSectionQuantity => 'Quantity';

  @override
  String get syncSectionCategory => 'Category';

  @override
  String get syncSectionAdditions => 'Newly added';

  @override
  String get syncLocalLabel => 'Local';

  @override
  String get syncServerLabel => 'Server';

  @override
  String get syncNow => 'Sync now';

  @override
  String get offlineBadge => 'Offline';

  @override
  String get mealplanTitle => '📅 Meal Plan';

  @override
  String get breakfast => 'Breakfast';

  @override
  String get lunch => 'Lunch';

  @override
  String get dinner => 'Dinner';

  @override
  String get addMealEntry => 'Add meal';

  @override
  String get selectRecipe => 'Select recipe';

  @override
  String get importRecipe => 'Import Recipe';

  @override
  String get url => 'URL';

  @override
  String get importLanguage => 'Language for OCR';

  @override
  String get setupTitle => 'Welcome to Mealie Recipes';

  @override
  String get setupSubtitle => 'Please configure your Mealie server.';

  @override
  String get serverUrl => 'Server URL';

  @override
  String get serverUrlPlaceholder => 'https://mealie.example.com';

  @override
  String get apiToken => 'API Token';

  @override
  String get apiTokenPlaceholder => 'Your API token';

  @override
  String get householdId => 'Household';

  @override
  String get householdIdPlaceholder => 'Family';

  @override
  String get shoppingListId => 'Shopping list ID';

  @override
  String get setupHouseholdListTitle => 'Household & shopping list';

  @override
  String get shoppingListLabel => 'Shopping list';

  @override
  String get setupHouseholdManualHint =>
      'Households could not be loaded — enter the household name manually.';

  @override
  String get setupExactTitle => 'Quantities on the shopping list';

  @override
  String get setupExactBody =>
      'In most countries you don\'t shop gram-precise — you put 1 pack of butter in the cart, not 200 g. In simple mode the app therefore converts recipe amounts to “1×”. In exact mode quantity and unit are kept 1:1 like the Mealie web app — including when typing new items (e.g. “200 g butter”). You can change this anytime in the settings.';

  @override
  String get setupExactSimpleTitle => 'Simple mode (1×)';

  @override
  String get setupExactSimpleBody =>
      'Ingredients land on the list as “1× item” — ideal for quick ticking off in the store.';

  @override
  String get setupExactExactTitle => 'Exact quantities';

  @override
  String get setupExactExactBody =>
      'Items appear with quantity and unit, e.g. “200 g butter” — exactly like the web app.';

  @override
  String get connect => 'Connect';

  @override
  String connectionError(String error) {
    return 'Connection failed: $error';
  }

  @override
  String get optionalHeaders => 'Optional HTTP headers (for reverse proxy)';

  @override
  String get settingsTitle => '⚙️ Settings';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get securitySettings => 'Security';

  @override
  String get showRecipeImages => 'Show recipe images';

  @override
  String get apiVersion => 'API version';

  @override
  String get language => 'Language';

  @override
  String get biometricLock => 'Biometric lock';

  @override
  String get biometricLockDescription => 'Unlock app with biometrics';

  @override
  String get enableLogging => 'Enable logging';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get setupContinue => 'Continue';

  @override
  String get back => 'Back';

  @override
  String get setupConnectStep => 'Connect to your server';

  @override
  String get resetSettings => 'Reset all settings';

  @override
  String get resetSettingsConfirm => 'This will reset all settings. Continue?';

  @override
  String get guestMode => 'Guest mode';

  @override
  String get appVersion => 'Version';

  @override
  String get leftoverFinder => 'Recipe Finder';

  @override
  String get addIngredient => 'Add ingredient';

  @override
  String get biometricPrompt => 'Authenticate to open Mealie Recipes';

  @override
  String get biometricFailed => 'Authentication failed';

  @override
  String get pendingRecipesTitle => 'Received recipes';

  @override
  String pendingRecipesFrom(Object names) {
    return 'From $names';
  }

  @override
  String get pendingRecipesOpenCooking => 'Open cooking mode';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get editRecipe => 'Edit Recipe';

  @override
  String get recipeName => 'Recipe name';

  @override
  String get prepTime => 'Prep time (min)';

  @override
  String get cookTime => 'Cook time (min)';

  @override
  String get totalTime => 'Total time (min)';

  @override
  String get recipeServings => 'Servings';

  @override
  String get rating => 'Rating';

  @override
  String get addIngredientLine => 'Add ingredient';

  @override
  String get addInstruction => 'Add step';

  @override
  String get removeIngredient => 'Remove ingredient';

  @override
  String get removeInstruction => 'Remove step';

  @override
  String get ingredientName => 'Ingredient';

  @override
  String get ingredientQuantity => 'Qty';

  @override
  String get ingredientUnit => 'Unit';

  @override
  String get ingredientNote => 'Note';

  @override
  String get instructionText => 'Step text';

  @override
  String get categories => 'Categories';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get saveSuccess => 'Recipe saved.';

  @override
  String get newCategory => 'New category';

  @override
  String get newTag => 'New tag';

  @override
  String get setRating => 'Set rating';

  @override
  String get homeWelcome => 'Welcome to Mealie Recipes! 👋';

  @override
  String homeWelcomeNamed(String name) {
    return 'Welcome $name, to Mealie Recipes! 👋';
  }

  @override
  String get shopping => 'Shopping';

  @override
  String get planning => 'Planning';

  @override
  String get other => 'Other';

  @override
  String get addRecipe => '➕ Add Recipe';

  @override
  String get completeShopping => 'Complete Shopping';

  @override
  String get shoppingCompleted => 'Shopping Completed';

  @override
  String get shoppingCompletedSubtitle => 'All in the cart! 🎉';

  @override
  String get shoppingOfflineNoCache => 'Offline – list not saved';

  @override
  String get shoppingOfflineNoCacheSubtitle =>
      'No items of this list are stored on this device yet. It will load as soon as you\'re back online.';

  @override
  String get essensplan => '📅 Meal Plan';

  @override
  String get resteverwertung => '🥗 Recipe Finder';

  @override
  String get copyCode => 'Copy Code';

  @override
  String get shareLink => 'Share Link';

  @override
  String get connectedFriends => 'Connected Friends';

  @override
  String get waitingForFriends => 'Waiting for friends...';

  @override
  String get sessionCode => 'SESSION CODE';

  @override
  String get loading => 'Loading...';

  @override
  String get urlInvalidScheme => 'URL must start with http:// or https://';

  @override
  String get urlAddScheme => 'Add https://';

  @override
  String get addItemPlaceholder => 'Add item...';

  @override
  String get completedItems => 'Completed';

  @override
  String get completeShoppingTitle => 'Complete shopping?';

  @override
  String get completeShoppingMessage => 'Delete completed items?';

  @override
  String get recipeListTitle => '📖 Recipes';

  @override
  String get importRecipeTitle => 'Upload new recipe';

  @override
  String get uploadRecipeUrl => 'Import via Recipe URL';

  @override
  String get uploadRecipeUrlHint =>
      'Enter the recipe URL to save it on your server';

  @override
  String get uploadOpenAI => 'Import from file via OpenAI';

  @override
  String get uploadOpenAIHint =>
      'Alternatively upload photos or a PDF of a recipe. If the recipe spans several pages, just add several — they are analyzed together by AI.';

  @override
  String get takePhoto => 'Camera';

  @override
  String get cameraPermissionDenied =>
      'No access to the camera. Allow it in your system settings to photograph recipes.';

  @override
  String get cameraUnavailable => 'No camera available on this device.';

  @override
  String get selectPhoto => 'Photos';

  @override
  String get selectPdf => 'PDF';

  @override
  String get openAIHintTitle => 'File Analysis Info';

  @override
  String get openAIHintBody =>
      'Recipe analysis uses the OpenAI API. Make sure your API key is configured in the Mealie server settings.';

  @override
  String get allDeleteConfirm => 'Delete all';

  @override
  String get entriesInOtherWeeks => 'There are entries in other weeks';

  @override
  String get availableWeeks => 'Available weeks:';

  @override
  String get currentWeek => 'Current Week';

  @override
  String get weekAbbreviation => 'Week';

  @override
  String get today => 'Today';

  @override
  String get selectDate => 'Select date';

  @override
  String get selectedRecipe => 'Selected recipe';

  @override
  String get confirmMeal => 'Schedule meal';

  @override
  String get searchRecipes => 'Search recipes';

  @override
  String get addCustomMeal => 'Add custom meal';

  @override
  String get diceModeButton => 'Roll random recipes';

  @override
  String get diceModeTitle => '3 random suggestions';

  @override
  String get diceBackToSearch => 'Back to search';

  @override
  String get diceNotEnoughRecipes =>
      'Not enough recipes for dice mode (need at least 3)';

  @override
  String get entrySingular => 'entry';

  @override
  String get entriesPlural => 'entries';

  @override
  String get deleteAllConfirmTitle => 'Delete all?';

  @override
  String get deleteAllConfirmMessage =>
      'Do you want to delete all archived purchases?';

  @override
  String get uploadFromUrlButton => 'Import recipe from URL';

  @override
  String get shareLinkImportHint =>
      'Mealie share link: the recipe is copied into your own group. Ingredients arrive as text and can be parsed afterwards.';

  @override
  String get shareLinkImportButton => 'Save to my recipes';

  @override
  String get shareLinkImportInvalid =>
      'This share link is invalid or has expired.';

  @override
  String get shareLinkImportSameGroup =>
      'This recipe is already in your group – opening it.';

  @override
  String get uploadingImage => 'Uploading...';

  @override
  String get uploadErrorTitle => 'Upload failed';

  @override
  String get uploadSuccessTitle => 'Upload successful';

  @override
  String get editImportedRecipeQuestion =>
      'Do you want to edit the new recipe now?';

  @override
  String get notNow => 'Not now';

  @override
  String get pdfTooLarge => 'The PDF file is too large (max 10 MB).';

  @override
  String get invalidUrl => 'Invalid URL. Please enter a valid HTTP(S) URL.';

  @override
  String get cookWithFriends => 'Cook with friends';

  @override
  String get cookFriendsSubtitle =>
      'Invite a friend to cook this recipe together';

  @override
  String get copied => 'Copied';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get startCooking => 'Start cooking';

  @override
  String get uploadToOwnServer => 'Save to my server';

  @override
  String get uploadingRecipe => 'Uploading recipe…';

  @override
  String get recipeUploadedToOwnServer => 'Recipe saved to your server';

  @override
  String get recipeUploadFailed => 'Upload failed';

  @override
  String get allowGuestSaveRecipes =>
      'Let guests save recipes to their own server';

  @override
  String get appIcon => 'App icon';

  @override
  String get name => 'Name';

  @override
  String get color => 'Color';

  @override
  String get randomColor => 'Random color';

  @override
  String get createFailed => 'Could not create';

  @override
  String get deleteFailed => 'Could not delete';

  @override
  String deleteOrganizerConfirm(String name) {
    return 'Delete \"$name\"? This also removes it on the server.';
  }

  @override
  String get connectionSection => 'Connection';

  @override
  String get token => 'Token';

  @override
  String get advancedOptions => 'Advanced options';

  @override
  String get mealieApiVersion => 'Mealie API version';

  @override
  String get sendOptionalHeaders => 'Send optional headers';

  @override
  String get offlineRecipeImages => 'Save recipe images offline';

  @override
  String get offlineRecipeImagesHint =>
      'Downloads all recipe images to the device – including the images in the steps and notes – so they show without a connection. Large collections can take up several hundred MB. Turning this off deletes the stored images.';

  @override
  String offlineRecipeImagesStatus(int count, int total, String size) {
    return 'Saved: $count/$total · $size';
  }

  @override
  String get offlineRecipeImagesDisableConfirm =>
      'Delete all saved recipe images?';

  @override
  String headerNameLabel(int n) {
    return 'Header $n name';
  }

  @override
  String headerValueLabel(int n) {
    return 'Header $n value';
  }

  @override
  String get value => 'Value';

  @override
  String get personalization => 'Personalization';

  @override
  String get showRecipeImagesSubtitle => 'Shows images in the recipe list';

  @override
  String get exactQuantities => 'Add exact quantities';

  @override
  String get exactQuantitiesSubtitle =>
      'Ingredients & typed items keep quantity and unit (e.g. 200 g butter) instead of 1x per item';

  @override
  String get remindToShop => 'Remind me to shop';

  @override
  String get remindToShopSubtitle =>
      'Notifies you when you\'re near a saved location and your shopping list has open items — even if the app is closed';

  @override
  String get shoppingReminderAddLocation => 'Add location';

  @override
  String get shoppingReminderMaxLocations => 'Maximum of 3 locations reached';

  @override
  String get shoppingReminderLocationServiceDisabled =>
      'Location services are turned off on this device';

  @override
  String get shoppingReminderPermissionTitle => 'Location access needed';

  @override
  String get shoppingReminderPermissionMessage =>
      'To remind you when you\'re near a shop, this needs \"Always\" location access — even while the app is closed. Please enable it in Settings.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get shoppingReminderLocationName => 'Name';

  @override
  String get shoppingReminderUseCurrentLocation => 'Use current location';

  @override
  String get shoppingReminderOrAddress => 'or enter an address';

  @override
  String get shoppingReminderAddress => 'Address';

  @override
  String get shoppingReminderAddressPlaceholder => 'Street, city';

  @override
  String get shoppingReminderSearchAddress => 'Search';

  @override
  String get shoppingReminderLocationFailed =>
      'Couldn\'t determine your location';

  @override
  String get shoppingReminderAddressNotFound => 'Address not found';

  @override
  String get ratingFailed =>
      'The rating could not be saved — please try again.';

  @override
  String get lastCooked => 'Last made';

  @override
  String get syncLastCooked => 'Update “last made”';

  @override
  String get syncLastCookedSubtitle =>
      'Saves today\'s date and a timeline entry on the server — like the Mealie web app.';

  @override
  String get developer => 'Developer';

  @override
  String get enableLoggingSubtitle =>
      'Records print/error logs (last 500 lines)';

  @override
  String get entriesLabel => 'Entries';

  @override
  String get fileSize => 'File size';

  @override
  String get showAction => 'Show';

  @override
  String get copy => 'Copy';

  @override
  String logsWithCount(int count) {
    return 'Logs ($count)';
  }

  @override
  String get noLogs => 'No logs available';

  @override
  String get logsTitle => 'Logs';

  @override
  String get required => 'Required';

  @override
  String get connectionFailedCheck => 'Connection failed. Check URL and token.';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get setupPasswordHint =>
      'Your password is not stored — the app logs you in once and generates an API token from it (same as Profile → API Tokens in the web app).';

  @override
  String get loginAndConnect => 'Log in & connect';

  @override
  String get loginInvalidCredentials => 'Username or password is incorrect.';

  @override
  String get apiTokenSaveHint =>
      'Token applied — please tap “Save changes” below.';

  @override
  String get renewApiToken => 'Renew API token';

  @override
  String get setupAuthChoiceTitle => 'How would you like to sign in?';

  @override
  String get authModePasswordTitle => 'Let the app create an API key for me';

  @override
  String get authModePasswordSubtitle =>
      'Sign in with username & password — the app generates a token automatically.';

  @override
  String get authModeTokenTitle => 'I already have an API key';

  @override
  String get authModeTokenSubtitle =>
      'Copied from the Mealie profile (Profile → API Tokens).';

  @override
  String keyN(int n) {
    return 'Key $n';
  }

  @override
  String valueN(int n) {
    return 'Value $n';
  }

  @override
  String get openCookingMode => 'Open cooking mode';

  @override
  String activeRecipes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active recipes',
      one: '1 active recipe',
    );
    return '$_temp0';
  }

  @override
  String get reparseIngredients => 'Re-parse ingredients';

  @override
  String get reparseIngredientsSubtitle =>
      'Split quantity/unit/ingredient (e.g. “200 g flour”)';

  @override
  String get reparseDone => 'Ingredients split – tap “Save changes” to apply';

  @override
  String get tagsAndCategories => 'Tags, categories & tools';

  @override
  String get tapToAddPhoto => 'Tap to add photo';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get searchingDevices => 'Searching for devices on the same Wi-Fi…';

  @override
  String get selectAll => 'Select all';

  @override
  String get importReminders => 'Import reminders';

  @override
  String get importGoogleTasks => 'Import Google Tasks';

  @override
  String get noTaskLists => 'No task lists found';

  @override
  String get noReminderLists => 'No reminder lists found';

  @override
  String importCount(int count) {
    return 'Import $count';
  }

  @override
  String get noIngredientsToLink => 'No ingredients to link yet';

  @override
  String get importLanguageSubtitle =>
      'Language for recipes imported from a photo or PDF';

  @override
  String get importLanguageSearch => 'Search language';

  @override
  String get importLanguageFollowApp => 'Same as app language';

  @override
  String get importLanguageNoMatch => 'No language found';

  @override
  String get setupImportLanguageTitle => 'AI recipe import';

  @override
  String get setupImportLanguageBody =>
      'Photos and PDFs can be turned into recipes by AI. Pick the language they should end up in — handy if your mother tongue is not available as an app language. You can change this later in the settings.';

  @override
  String get setupImportLanguageSearchHint =>
      'Use the search in the picker to find languages the app interface does not offer.';

  @override
  String get setupCachingKeepOpenTitle => 'Please keep the app open';

  @override
  String get setupCachingKeepOpenBody =>
      'Loading runs in the foreground. Leave the app open until it finishes — if you close it or switch away for too long, the process stops and starts over later.';

  @override
  String get supportContact => 'Contact support';

  @override
  String get supportDialogMessage =>
      'Describe your problem and we will get back to you. The log helps a lot with troubleshooting — you can attach it as a text file.';

  @override
  String get supportWithoutLogs => 'Without log';

  @override
  String get supportWithLogs => 'Attach log';

  @override
  String get supportMailSubject => 'Mealie Recipes — Support';

  @override
  String get supportMailHint => 'Please describe your problem here:';

  @override
  String get supportLogsEmpty =>
      'The log is empty. Turn on logging, reproduce the problem and then send it.';

  @override
  String supportAddressCopied(String email) {
    return 'Address copied: $email';
  }

  @override
  String supportNoMailApp(String email) {
    return 'No mail app set up – address copied: $email. Choose another app to write to us.';
  }

  @override
  String get createRecipeFromImages => 'Create recipe';

  @override
  String imagePagesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages selected',
      one: '1 page selected',
    );
    return '$_temp0';
  }

  @override
  String get imagePagesHint =>
      'The first image becomes the recipe\'s main image. Press and hold a page to reorder it.';

  @override
  String get mainImageBadge => 'Main';

  @override
  String maxImagesReached(int max) {
    return 'You can add up to $max images per recipe.';
  }

  @override
  String get removePage => 'Remove page';

  @override
  String get preparingPdf => 'Processing PDF...';

  @override
  String get recipeOptionsTitle => 'Options';

  @override
  String get exportAsPdf => 'Export as PDF';

  @override
  String get generatingPdf => 'Generating PDF…';

  @override
  String get pdfExportFailed => 'PDF export failed';

  @override
  String get recipeTime => 'Time';

  @override
  String get addIngredientSection => 'Add section';

  @override
  String get aiImportToggle => 'Analyze with AI';

  @override
  String get aiImportToggleHint =>
      'Also for recipe videos (YouTube, Instagram, TikTok …) and pages the regular import can\'t read. Requires an AI provider on your Mealie server — for videos also an audio provider.';

  @override
  String get aiImportButton => 'Import with AI';

  @override
  String get aiImportRunning =>
      'The AI is analyzing the link … videos can take a few minutes.';

  @override
  String get aiImportFailed =>
      'The AI import failed. Check the AI settings on your Mealie server.';

  @override
  String get stepHeadingLabel => 'Step heading (optional)';

  @override
  String get linkedRecipeLabel => 'Linked recipe';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolsOtherSection => 'Other tools';

  @override
  String get prepareTools => 'Please get the following tools ready';

  @override
  String get newTool => 'New tool';

  @override
  String get renameAction => 'Rename';

  @override
  String get organizerEmpty =>
      'Nothing here yet. Tap “+” in the top right to create one.';

  @override
  String organizerRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '1 recipe',
      zero: 'No recipes',
    );
    return '$_temp0';
  }

  @override
  String get toolOnHand => 'On hand';

  @override
  String get mealDiceSettingsHint =>
      'Choose categories and tags for each meal. When you roll the dice, only recipes with at least one of them are suggested. The same entry can be used for several meals.';

  @override
  String get mealDiceSettingsNoneHint =>
      'Nothing selected for this meal: the dice picks automatically by category names like “Breakfast”, “Lunch” or “Dinner”.';

  @override
  String get mealDiceAutoHintTitle => 'Automatic selection';

  @override
  String get mealDiceAutoHintBody =>
      'No categories or tags are set for this meal yet. The dice therefore looks for categories like “Breakfast”, “Lunch” or “Dinner” and fills up with other recipes.\n\nTo choose your own: in the meal plan, tap the gear icon next to “+”.';

  @override
  String get dontShowAgain => 'Don\'t show again';

  @override
  String get mealDiceNoMatches =>
      'No recipe matches the categories and tags selected for this meal.';

  @override
  String mealDiceFewMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Only $count matching recipes',
      one: 'Only 1 matching recipe',
    );
    return '$_temp0';
  }

  @override
  String get commentsTitle => 'Comments';

  @override
  String get commentHint => 'Write a comment…';

  @override
  String get commentSaveFailed => 'The comment could not be saved.';

  @override
  String get commentDeleteConfirm => 'Delete this comment?';

  @override
  String get cookingDoneCommentLabel => 'Comment (optional)';

  @override
  String get cookingDoneCommentHint =>
      'How did it turn out? Tips for next time…';

  @override
  String get nutritionTitle => 'Nutrition';

  @override
  String get nutritionPerServing => 'per serving';

  @override
  String get nutritionCalories => 'Calories';

  @override
  String get nutritionFat => 'Fat';

  @override
  String get nutritionSaturatedFat => 'Saturated fat';

  @override
  String get nutritionTransFat => 'Trans fat';

  @override
  String get nutritionUnsaturatedFat => 'Unsaturated fat';

  @override
  String get nutritionCholesterol => 'Cholesterol';

  @override
  String get nutritionSodium => 'Sodium';

  @override
  String get nutritionCarbohydrates => 'Carbohydrates';

  @override
  String get nutritionFiber => 'Fiber';

  @override
  String get nutritionSugar => 'Sugar';

  @override
  String get nutritionProtein => 'Protein';

  @override
  String get timelineTitle => 'Timeline';

  @override
  String get timelineMadeThis => 'I made this';

  @override
  String timelineUserMadeThis(String name) {
    return '$name made this';
  }

  @override
  String get timelineEmpty => 'No timeline entries yet.';

  @override
  String get timelineDate => 'Date';

  @override
  String get timelineNoteHint => 'Note (optional)';

  @override
  String get timelineAddPhoto => 'Add photo';

  @override
  String get timelineRemovePhoto => 'Remove photo';

  @override
  String get timelineSaved => 'Added to the timeline';

  @override
  String get timelineSaveFailed => 'Could not add to the timeline';

  @override
  String get timelineImageFailed =>
      'Entry saved, but the photo could not be uploaded';

  @override
  String get timelineDeleteConfirm => 'Delete this entry from the timeline?';

  @override
  String get timelineEditNote => 'Edit note';

  @override
  String get timelineUnknownRecipe => 'Recipe not found';

  @override
  String get cookingDonePhotoHint => 'Photo for the Mealie timeline (optional)';

  @override
  String get assetsTitle => 'Attachments';

  @override
  String get assetsAdd => 'Add attachment';

  @override
  String get assetsChooseFile => 'File';

  @override
  String get assetsUploading => 'Uploading…';

  @override
  String get assetsUploadFailed => 'Attachment could not be uploaded';

  @override
  String assetsDeleteConfirm(String name) {
    return 'Remove “$name” from the attachments?';
  }

  @override
  String get assetsOpenFailed => 'Attachment could not be opened';

  @override
  String get assetsUnsupported =>
      'Mealie only supports PDF, images, TXT, MD, CSV and JSON.';

  @override
  String get assetsShare => 'Share';

  @override
  String get mealRulesTitle => 'Mealie rules';

  @override
  String get mealRulesHint =>
      'Also used by the Mealie web app. If several rules apply to the day and meal, all of them must match. If no rule applies, the dice picks from all recipes.';

  @override
  String get mealRuleAdd => 'Add rule';

  @override
  String get mealRuleNewTitle => 'New rule';

  @override
  String get mealRuleEditTitle => 'Edit rule';

  @override
  String get mealRuleDay => 'Day';

  @override
  String get mealRuleAnyDay => 'Any day';

  @override
  String get mealRuleMealType => 'Meal';

  @override
  String get mealRuleAnyMeal => 'Any meal';

  @override
  String get mealRuleConditionsTitle => 'Conditions';

  @override
  String get mealRuleAllRecipes => 'All recipes';

  @override
  String get mealRuleDeleteConfirm => 'Delete this rule?';

  @override
  String get mealRulesOffline =>
      'Mealie rules are unavailable right now – the dice uses the app selection.';

  @override
  String get mealRulesNoMatches =>
      'No recipes match the Mealie rules for this meal.';

  @override
  String get mealTypeSide => 'Side';

  @override
  String get mealTypeSnack => 'Snack';

  @override
  String get mealTypeDrink => 'Drink';

  @override
  String get mealTypeDessert => 'Dessert';

  @override
  String get foodsTitle => 'Foods';

  @override
  String get foodsOtherSection => 'Other foods';

  @override
  String get unitsTitle => 'Units';

  @override
  String get newFood => 'New food';

  @override
  String get newUnit => 'New unit';

  @override
  String get editFood => 'Edit food';

  @override
  String get editUnit => 'Edit unit';

  @override
  String get pluralNameLabel => 'Plural name';

  @override
  String get abbreviationLabel => 'Abbreviation';

  @override
  String get pluralAbbreviationLabel => 'Plural abbreviation';

  @override
  String get mergeAction => 'Merge';

  @override
  String mergeIntoTitle(String name) {
    return 'Merge “$name” into…';
  }

  @override
  String mergeConfirm(String from, String to) {
    return '“$from” will be merged into “$to”: all recipes and shopping lists will use “$to” afterwards, and “$from” will be deleted.';
  }

  @override
  String get mergeFailed => 'Merge failed';

  @override
  String foodUnitDeleteConfirm(String name) {
    return 'Delete “$name”? Ingredients that use it will lose the reference.';
  }

  @override
  String get foodsUnitsEmpty => 'No entries yet.';

  @override
  String mealRuleConditionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conditions',
      one: '1 condition',
    );
    return '$_temp0';
  }

  @override
  String get showAll => 'Show all';

  @override
  String get mealDiceModeTitle => 'Dice uses';

  @override
  String get mealDiceModeApp => 'App selection';

  @override
  String get switchListTitle => 'Switch list';

  @override
  String get newShoppingList => 'New shopping list';

  @override
  String shoppingListDeleteConfirm(String name) {
    return 'Delete “$name”? All items in it will be deleted too.';
  }

  @override
  String get labelOrderTitle => 'Sort labels';

  @override
  String get labelOrderHint =>
      'Drag to sort. Applies to this list – in the Mealie web app too.';

  @override
  String get labelOrderEmpty => 'This list has no labels yet.';

  @override
  String get useAsActiveList => 'Use as active list';

  @override
  String get activeListBadge => 'Active';

  @override
  String get foodLabelLabel => 'Label';

  @override
  String get foodNoLabel => 'No label';

  @override
  String get aliasesLabel => 'Aliases';

  @override
  String get aliasAddHint => 'Add alias';

  @override
  String get foodOnHand => 'On hand in the household';

  @override
  String get timelineChildRecipesTitle => 'Also add for linked recipes';

  @override
  String timelineMadeForRecipe(String recipe) {
    return 'Made for $recipe';
  }

  @override
  String get timelineFilter => 'Filter entries';

  @override
  String get timelineTypeComment => 'Made & notes';

  @override
  String get timelineTypeInfo => 'Info';

  @override
  String get timelineTypeSystem => 'System';

  @override
  String get listManagementTitle => 'Shopping lists';

  @override
  String get managementTitle => 'More';

  @override
  String get pinToHome => 'Add to home screen';

  @override
  String get unpinFromHome => 'Remove from home screen';

  @override
  String homeScreenFull(int count) {
    return 'The home screen is full – at most $count tiles. Remove another tile under “More” first.';
  }

  @override
  String get selectAction => 'Select';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get assignLabelAction => 'Assign label';

  @override
  String get assignLabelOverwriteHint =>
      'Overwrites the label of all selected foods.';

  @override
  String deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count entries?',
      one: 'Delete 1 entry?',
    );
    return '$_temp0';
  }

  @override
  String get seedDataAction => 'Load default data';

  @override
  String get seedFoodsHint =>
      'Creates Mealie\'s default foods in the selected language.';

  @override
  String get seedUnitsHint =>
      'Creates Mealie\'s default units in the selected language.';

  @override
  String get seedLanguageLabel => 'Language';

  @override
  String get seedDuplicateWarning =>
      'You already have entries. Mealie does not reconcile duplicates – you\'ll have to merge them yourself afterwards.';

  @override
  String get seedDone => 'Default data created';

  @override
  String get seedFailed => 'Default data could not be loaded';

  @override
  String get exportAction => 'Export';

  @override
  String get substitutionsLabel => 'Substitutes';

  @override
  String get substitutionAddHint => 'Add substitute';

  @override
  String get substitutionFoodLabel => 'Food (optional)';

  @override
  String get substitutionNoteLabel => 'Note (optional)';

  @override
  String get substitutionNeedOne => 'Enter a food or a note';

  @override
  String get useAbbreviationLabel => 'Use abbreviation';

  @override
  String get useAbbreviationHint => 'Show “g” instead of “gram” in recipes';

  @override
  String get fractionLabel => 'Display as fraction';

  @override
  String get fractionHint => '½ instead of 0.5';

  @override
  String get standardizationTitle => 'Standardization';

  @override
  String get standardizationHint =>
      'For conversions: 1 of this unit equals … (e.g. 1 tbsp = 15 milliliters).';

  @override
  String get standardQuantityLabel => 'Standard quantity';

  @override
  String get standardUnitLabel => 'Standard unit';

  @override
  String get standardUnitNone => 'None';

  @override
  String get stdFluidOunce => 'Fluid ounce (fl oz)';

  @override
  String get stdCup => 'Cup (US)';

  @override
  String get stdOunce => 'Ounce (oz)';

  @override
  String get stdPound => 'Pound (lb)';

  @override
  String get stdMilliliter => 'Milliliter';

  @override
  String get stdLiter => 'Liter';

  @override
  String get stdGram => 'Gram';

  @override
  String get stdKilogram => 'Kilogram';

  @override
  String get labelsTitle => 'Labels';

  @override
  String get newLabel => 'New label';

  @override
  String get editLabel => 'Edit label';

  @override
  String get colorLabel => 'Color';

  @override
  String labelDeleteConfirm(String name) {
    return 'Delete “$name”? Items and foods will lose this label.';
  }

  @override
  String get importMenuAction => 'Import';

  @override
  String get archivedEmpty =>
      'No archived purchases yet. Tap “Complete Shopping” after shopping – the checked items will be stored here.';

  @override
  String get sectionTitleLabel => 'Section title';

  @override
  String get clearSection => 'Clear section';

  @override
  String get noPermissionGeneric =>
      'You don\'t have permission for this in Mealie. Ask an admin or household manager.';

  @override
  String get noPermissionEditRecipe =>
      'You can\'t edit this recipe – it\'s locked or belongs to another household. Only its creator or an admin can.';

  @override
  String get noPermissionDeleteRecipe =>
      'Only the recipe\'s creator or an admin can delete it.';

  @override
  String get noPermissionDemoteSelf =>
      'You can\'t remove your own admin rights.';

  @override
  String get recipeLockedHint => 'Locked – only its creator can edit it';

  @override
  String get recipeDeleteOwnerOnlyHint =>
      'Only its creator or an admin can delete';

  @override
  String get organizeReadOnlyHint =>
      'View only: creating, changing and deleting requires the permission “User can manage foods, tags, and categories”.';

  @override
  String get notesNotSavedNoPermission =>
      'Note not saved – you don\'t have permission to edit this recipe.';

  @override
  String get userManagementTitle => 'User Management';

  @override
  String get editUserTitle => 'Edit User';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get usernameLabel => 'Username';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get householdLabel => 'Household';

  @override
  String get permissionsTitle => 'Permissions';

  @override
  String get administratorLabel => 'Administrator';

  @override
  String get permCanInvite => 'User can invite others to group';

  @override
  String get permCanManage => 'User can manage group settings';

  @override
  String get permCanManageHousehold => 'User can manage household';

  @override
  String get permCanOrganize => 'User can manage foods, tags, and categories';

  @override
  String get advancedFeaturesLabel => 'Enable advanced features';

  @override
  String get passwordResetLinkAction => 'Generate Password Reset Link';

  @override
  String get resetLockedUsersAction => 'Reset Locked Users';

  @override
  String get inviteLinkTitle => 'Invite Link';

  @override
  String get inviteAction => 'Invite';

  @override
  String get userUpdated => 'User updated';

  @override
  String get createUserTitle => 'Create user';

  @override
  String get userCreated => 'User created';

  @override
  String userDeleteConfirm(String name) {
    return 'Delete “$name”? The account will be removed from Mealie.';
  }

  @override
  String get passwordResetLinkCopied =>
      'Link copied – pass it on to the user. It is only valid for a limited time.';

  @override
  String lockedUsersReset(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users unlocked',
      one: '1 user unlocked',
      zero: 'No locked users',
    );
    return '$_temp0';
  }

  @override
  String get inviteUsesLabel => 'Number of uses';

  @override
  String get inviteCreated => 'Invite link created';

  @override
  String get inviteEmailHint =>
      'Email address (optional – Mealie will send the invitation)';

  @override
  String get inviteEmailSent => 'Invitation sent by email';

  @override
  String get inviteEmailFailed =>
      'The email couldn\'t be sent (is SMTP set up in Mealie?). The link still works.';

  @override
  String get copyLinkAction => 'Copy link';

  @override
  String get youLabel => 'You';

  @override
  String get membersPermissionsHint =>
      'You can change the permissions of your household members – but not your own.';

  @override
  String get householdManagementTitle => 'Household Management';

  @override
  String get householdsTitle => 'Households';

  @override
  String get createHouseholdTitle => 'Create Household';

  @override
  String get householdNameLabel => 'Household Name';

  @override
  String get householdPreferencesTitle => 'Household Preferences';

  @override
  String get privateHouseholdLabel => 'Private Household';

  @override
  String get privateHouseholdHint =>
      'Setting your household to private will disable all public view options. This overrides any individual public view settings';

  @override
  String get lockRecipeEditsLabel => 'Lock recipe edits from other households';

  @override
  String get lockRecipeEditsHint =>
      'When enabled only users in your household can edit recipes created by your household';

  @override
  String get householdRecipePreferencesTitle => 'Household Recipe Preferences';

  @override
  String get groupsTitle => 'Groups';

  @override
  String get groupLabel => 'Group';

  @override
  String get createGroupTitle => 'Create Group';

  @override
  String get groupNameLabel => 'Group Name';

  @override
  String get groupPreferencesTitle => 'Group Preferences';

  @override
  String get privateGroupLabel => 'Private Group';

  @override
  String get privateGroupHint =>
      'Setting your group to private will disable all public view options. This overrides any individual public view settings';

  @override
  String get firstDayOfWeekLabel => 'First day of the week';

  @override
  String get showAnnouncementsLabel => 'Show announcements from Mealie';

  @override
  String get recipePublicDefaultLabel =>
      'Allow users outside of your group to see your recipes';

  @override
  String get recipeShowNutritionDefaultLabel => 'Show nutrition information';

  @override
  String get recipeShowAssetsDefaultLabel => 'Show recipe assets';

  @override
  String get recipeLandscapeDefaultLabel => 'Default to landscape view';

  @override
  String get recipeDisableCommentsDefaultLabel =>
      'Disable users from commenting on recipes';

  @override
  String get myHouseholdSection => 'My household';

  @override
  String get myGroupSection => 'My group';

  @override
  String get preferencesSaved => 'Settings saved';

  @override
  String get cannotDeleteWithUsers =>
      'Still has users – move or delete them in User Management first.';

  @override
  String deleteHouseholdConfirm(String name) {
    return 'Delete household “$name”?';
  }

  @override
  String deleteGroupConfirm(String name) {
    return 'Delete group “$name”?';
  }

  @override
  String usersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users',
      one: '1 user',
      zero: 'No users',
    );
    return '$_temp0';
  }

  @override
  String get originalUrlLabel => 'Original URL';

  @override
  String get copyTextAction => 'Copy text';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get changelogEnglishHint =>
      'The release notes are available in English only.';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmpty =>
      'No favorites yet. Tap the heart on a recipe to collect it here.';

  @override
  String get changelogTitle => 'Changelog';

  @override
  String get changeProfileImage => 'Change profile picture';

  @override
  String get profileImageUpdated => 'Profile picture updated';

  @override
  String get profileImageFailed => 'Profile picture could not be uploaded';

  @override
  String get myAccountTitle => 'My account';

  @override
  String get ownAccountHint =>
      'Here you can edit your own account. Other users are managed by administrators and members with the \"manage\" permission.';

  @override
  String get changePasswordAction => 'Change password';

  @override
  String get currentPasswordLabel => 'Current password';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get passwordTooShort => 'At least 8 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get passwordUpdated => 'Password updated';

  @override
  String get passwordChangeFailed => 'Password could not be changed';

  @override
  String passwordManagedExternally(String method) {
    return 'You sign in via $method — change your password there.';
  }

  @override
  String get bulkAddHint => 'One line per entry.';

  @override
  String bulkAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count entries',
      one: 'Add 1 entry',
    );
    return '$_temp0';
  }

  @override
  String get linkRecipeAction => 'Link recipe';

  @override
  String get useFoodAction => 'Use food instead of recipe';

  @override
  String get addSubstitutionsAction => 'Add substitutions';

  @override
  String get clearSubstitutionsAction => 'Clear substitutions';

  @override
  String get recipeSubstitutionsTitle => 'Substitutions';

  @override
  String get substitutionUnknownFood =>
      'Existing foods only – use the note otherwise';

  @override
  String get insertAboveAction => 'Insert above';

  @override
  String get insertBelowAction => 'Insert below';

  @override
  String get moveToTopAction => 'Move to top';

  @override
  String get moveToBottomAction => 'Move to bottom';

  @override
  String get linkReferencesAction => 'Link references';

  @override
  String get editMarkdownAction => 'Edit Markdown';

  @override
  String get previewMarkdownAction => 'Preview Markdown';

  @override
  String get insertStepImageAction => 'Upload image';

  @override
  String get mergeAboveAction => 'Merge above';

  @override
  String get linkedToOtherStep => 'Linked to other step';

  @override
  String get noNotesToLink => 'No notes to link';

  @override
  String get ownerLabel => 'Owner';

  @override
  String get ingredientParserTitle => 'Ingredient Parser';

  @override
  String ingredientParserHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ingredients aren\'t structured yet. Pick a parser, check the result, apply.',
      one:
          '1 ingredient isn\'t structured yet. Pick a parser, check the result, apply.',
    );
    return '$_temp0';
  }

  @override
  String get parserNlp => 'Natural Language Processor';

  @override
  String get parserBrute => 'Brute Parser';

  @override
  String get parserOpenai => 'OpenAI Parser';

  @override
  String get parserApp => 'Offline (app)';

  @override
  String get parseFailed => 'Parsing failed';

  @override
  String get parseAction => 'Parse';

  @override
  String applyParsedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apply $count ingredients',
      one: 'Apply 1 ingredient',
      zero: 'Nothing selected',
    );
    return '$_temp0';
  }

  @override
  String get parsedNewBadge => 'new';

  @override
  String get hoursShort => 'h';

  @override
  String get minutesShort => 'min';

  @override
  String get timeExtraHint => 'Extra, e.g. “plus overnight”';

  @override
  String get yieldLabel => 'Yield';

  @override
  String get yieldTextLabel => 'Yield Text';

  @override
  String get prepTimeLabel => 'Prep Time';

  @override
  String get performTimeLabel => 'Cook Time';

  @override
  String get totalTimeLabel => 'Total Time';

  @override
  String get settingPublicRecipe => 'Public Recipe';

  @override
  String get settingShowNutrition => 'Show Nutrition Values';

  @override
  String get settingShowAssets => 'Show Assets';

  @override
  String get settingLandscapeView => 'Landscape View';

  @override
  String get settingDisableComments => 'Disable Comments';

  @override
  String get settingDisableAmount => 'Disable Ingredient Amounts';

  @override
  String get settingLocked => 'Locked';

  @override
  String get settingLockedOwnerOnly =>
      'Only the creator can lock or unlock the recipe.';

  @override
  String get apiExtrasTitle => 'API Extras';

  @override
  String get apiExtrasHint =>
      'Custom key/value pairs for 3rd party applications, e.g. to trigger automations.';

  @override
  String get extraKeyLabel => 'Key';

  @override
  String get extraValueLabel => 'Value';

  @override
  String get addExtraAction => 'Add extra';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get discardChangesConfirm => 'Discard unsaved changes?';

  @override
  String get discardChanges => 'Discard Changes';

  @override
  String get imageFromUrl => 'Image from URL';

  @override
  String get deleteRecipeImage => 'Delete Recipe Image';

  @override
  String get deleteRecipeImageConfirm =>
      'Are you sure you want to delete this recipe image?';

  @override
  String get bulkAddIngredients => 'Bulk add ingredients';

  @override
  String get bulkAddSteps => 'Bulk add steps';

  @override
  String get stepImageFailed => 'Image could not be uploaded';

  @override
  String get servingsAndTimes => 'Servings & times';

  @override
  String get recipeSettingsTitle => 'Recipe Settings';

  @override
  String get jsonEditorTitle => 'JSON Editor';

  @override
  String get jsonInvalid => 'Invalid JSON – please check.';

  @override
  String get editorOfflineHint =>
      'Opened offline: saving needs a connection. Newer Mealie fields (e.g. substitutions) are kept unchanged.';

  @override
  String get parseLineFailed => 'Not recognized – stays unchanged';

  @override
  String get createManualTitle => 'Create recipe manually';

  @override
  String get createManualHint =>
      'Enter a name – add ingredients, steps, image and everything else afterwards in the recipe editor.';

  @override
  String get createManualButton => 'Create & edit';

  @override
  String get changelogEmpty => 'No entries for this version yet.';

  @override
  String get finderDescription =>
      'Search for recipes based on ingredients you have on hand. You can also filter by tools you have available, and set a maximum number of missing ingredients or tools.';

  @override
  String get finderSelectedIngredients => 'Selected Ingredients';

  @override
  String get finderNoIngredientsSelected => 'No ingredients selected';

  @override
  String get finderMissing => 'Missing';

  @override
  String get finderNoRecipesFound => 'No recipes found';

  @override
  String get finderNoRecipesFoundDescription =>
      'Try adding more ingredients to your search or adjusting your filters';

  @override
  String get finderIncludeFoodsOnHand => 'Include Ingredients On Hand';

  @override
  String get finderIncludeToolsOnHand => 'Include Tools On Hand';

  @override
  String get finderIncludeSubstitutions => 'Include Substitutions';

  @override
  String get finderSubstituting => 'Substituting';

  @override
  String finderSubstituteForFood(String substitute, String food) {
    return '$substitute for $food';
  }

  @override
  String get finderMaxMissingIngredients => 'Max Missing Ingredients';

  @override
  String get finderMaxMissingTools => 'Max Missing Tools';

  @override
  String get finderSelectedTools => 'Selected Tools';

  @override
  String get finderReadyToMake => 'Ready to Make';

  @override
  String get finderAlmostReadyToMake => 'Almost Ready to Make';

  @override
  String get finderSettings => 'Settings';

  @override
  String get finderLoadingRecipes => 'Loading Recipes';

  @override
  String get finderClearSelection => 'Clear Selection';

  @override
  String get finderOfflineHint =>
      'No connection to the server – results come from the recipes stored on this device.';

  @override
  String get sendPeerOfflineHint =>
      'Not reachable right now – arrives when the app is opened there';

  @override
  String sendDeliveredLater(String device) {
    return '“$device” is not reachable right now. The recipe will arrive as soon as the app is opened there.';
  }

  @override
  String get sendQueuedOffline =>
      'No connection right now. The recipe will be sent automatically as soon as you\'re back online.';

  @override
  String get searchHasAll => 'Has All';

  @override
  String get searchHasAny => 'Has Any';

  @override
  String get recipeFilterTitle => 'Filter';

  @override
  String get finderOtherFilters => 'Other Filters';

  @override
  String get qfOpEquals => 'equals';

  @override
  String get qfOpNotEquals => 'does not equal';

  @override
  String get qfOpGreater => 'is greater than';

  @override
  String get qfOpGreaterEq => 'is greater than or equal to';

  @override
  String get qfOpLess => 'is less than';

  @override
  String get qfOpLessEq => 'is less than or equal to';

  @override
  String get qfOpNewerThan => 'is newer than';

  @override
  String get qfOpOlderThan => 'is older than';

  @override
  String qfDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get filterResetAll => 'Reset all filters';

  @override
  String get filterAny => 'Any';

  @override
  String get filterOfflineIgnored =>
      'Offline, the “Other Filters” can only be applied in their simple form.';

  @override
  String linkedRecipesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linked Recipes',
      one: 'One Linked Recipe',
      zero: 'No Linked Recipes',
    );
    return '$_temp0';
  }

  @override
  String get shoppingReminderNotificationsOff =>
      'Notifications are turned off for Mealie Recipes — without them the shopping reminder can\'t appear. Please allow notifications in the settings.';

  @override
  String get shoppingReminderInactiveHint =>
      'The shopping reminder can\'t work right now: please set location access to “Always” and allow notifications.';

  @override
  String get bulkImportTitle => 'Bulk URL Import';

  @override
  String get bulkImportDescription =>
      'The Bulk recipe importer allows you to import multiple recipes at once by queueing the sites on the backend and running the task in the background. This can be useful when initially migrating to Mealie, or when you want to import a large number of recipes.';

  @override
  String get bulkAddTitle => 'Bulk Add';

  @override
  String get bulkImportSetOrganizers => 'Set Categories and Tags';

  @override
  String get bulkImportStarted => 'Bulk Import process has started';

  @override
  String get bulkImportFailed => 'Bulk import process has failed';

  @override
  String get bulkImportReports => 'Bulk Imports';

  @override
  String get bulkImportUrlHint => 'Recipe URL';

  @override
  String get migrationsTitle => 'Data Migrations';

  @override
  String get migrationsDescription =>
      'Recipes can be migrated from another supported application to Mealie. This is a great way to get started with Mealie. Moving data between Mealie instances, or restoring an earlier Mealie backup, is done with the backup and restore tools instead.';

  @override
  String get migrationNew => 'New Migration';

  @override
  String get migrationChooseType => 'Choose Migration Type';

  @override
  String get noFileSelected => 'No File Selected';

  @override
  String migrationTagAll(String tag) {
    return 'Tag all recipes with $tag tag';
  }

  @override
  String get migrationPrevious => 'Previous Migrations';

  @override
  String get migrationMealieDescription =>
      'Mealie can import recipes from the Mealie application from a pre v1.0 release. Export your recipes from your old instance, and upload the zip file below. Note that only recipes can be imported from the export. This applies only to instances older than v1.0. A backup taken from v1.0 or later should be restored with the backup and restore tools.';

  @override
  String get migrationChowdownDescription =>
      'Mealie natively supports the chowdown repository format. Download the code repository as a .zip file and upload it below.';

  @override
  String get migrationCopyMeThatDescription =>
      'Mealie can import recipes from Copy Me That. Export your recipes in HTML format, then upload the .zip below.';

  @override
  String get migrationMyRecipeBoxDescription =>
      'Mealie can import recipes from My Recipe Box. Export your recipes in CSV format, then upload the .csv file below.';

  @override
  String get migrationNextcloudDescription =>
      'Nextcloud recipes can be imported from a zip file that contains the data stored in Nextcloud. See the example folder structure below to ensure your recipes are able to be imported.';

  @override
  String get migrationPaprikaDescription =>
      'Mealie can import recipes from the Paprika application. Export your recipes from paprika, rename the export extension to .zip and upload it below.';

  @override
  String get migrationPlanToEatDescription =>
      'Mealie can import recipes from Plan to Eat. Upload a ZIP archive, CSV, or TXT file exported from Plan to Eat.';

  @override
  String get migrationRecipeKeeperDescription =>
      'Mealie can import recipes from Recipe Keeper. Export your recipes in zip format, then upload the .zip file below.';

  @override
  String get migrationTandoorDescription =>
      'Mealie can import recipes from Tandoor. Export your data in the \"Default\" format, then upload the .zip below.';

  @override
  String get migrationCooknDescription =>
      'Mealie can import recipes from DVO Cook\'n X3. Export a cookbook or menu in the \"Cook\'n\" format, rename the export extension to .zip, then upload the .zip below.';

  @override
  String get reportTitle => 'Report';

  @override
  String get recipeDataTitle => 'Recipe Data';

  @override
  String get recipeDataDescription =>
      'Use this section to manage the data associated with your recipes. You can perform several bulk actions on your recipes including exporting, deleting, tagging, and assigning categories.';

  @override
  String get recipeDataTagTitle => 'Tag Recipes';

  @override
  String get recipeDataCategorizeTitle => 'Categorize Recipes';

  @override
  String get recipeDataSettingsTitle => 'Update Settings';

  @override
  String get recipeDataExportTitle => 'Export Recipes';

  @override
  String get recipeDataDeleteTitle => 'Delete Recipes';

  @override
  String recipeDataExportConfirm(int count) {
    return 'The following recipes ($count) will be exported.';
  }

  @override
  String get recipeDataExportsTitle => 'Data Exports';

  @override
  String get recipeDataExportsDescription =>
      'This section provides links to available exports that are ready to download. These exports do expire, so be sure to grab them while they\'re still available.';

  @override
  String get recipeDataPurgeExports => 'Purge Exports';

  @override
  String get recipeDataPurgeConfirm =>
      'Are you sure you want to delete all export data?';

  @override
  String get recipeActionsTitle => 'Recipe Actions';

  @override
  String get recipeActionNew => 'New Recipe Action';

  @override
  String get recipeActionEdit => 'Edit Recipe Action';

  @override
  String get recipeActionTypeLink => 'Link';

  @override
  String get recipeActionTypePost => 'Post';

  @override
  String get webhooksTitle => 'Webhooks';

  @override
  String get webhooksDescription =>
      'The webhooks defined below will be executed when a meal is defined for the day. At the scheduled time the webhooks will be sent with the data from the recipe that is scheduled for the day. Note that webhook execution is not exact. The webhooks are executed on a 5 minutes interval so the webhooks will be executed within 5 +/- minutes of the scheduled.';

  @override
  String get webhookName => 'Webhook Name';

  @override
  String get webhookUrl => 'Webhook URL';

  @override
  String get notifiersTitle => 'Notifiers';

  @override
  String get notifiersDescription =>
      'Set up email and push notifications that trigger on specific events.';

  @override
  String get notifierNew => 'New Notification';

  @override
  String get notifierDescription =>
      'Mealie uses the Apprise library to generate notifications. They offer many options for services to use for notifications. Refer to their wiki for a comprehensive guide on how to create the URL for your service. If available, selecting the type of your notification may include extra features.';

  @override
  String get notifierAppriseUrl => 'Apprise URL';

  @override
  String get notifierAppriseUrlSkipped => 'Apprise URL (skipped if blank)';

  @override
  String get notifierAppriseUrlBlankHint =>
      'Since Apprise URLs typically contain sensitive information, this field is left intentionally blank while editing. If you wish to update the URL, please enter the new one here, otherwise leave it blank to keep the current URL.';

  @override
  String get notifierEnable => 'Enable Notifier';

  @override
  String get notifierWhatEvents =>
      'What events should this notifier subscribe to?';

  @override
  String get notifierRecipeEvents => 'Recipe Events';

  @override
  String get notifierUserEvents => 'User Events';

  @override
  String get notifierMealplanEvents => 'Meal Plan Events';

  @override
  String get notifierShoppingListEvents => 'Shopping List Events';

  @override
  String get notifierCookbookEvents => 'Cookbook Events';

  @override
  String get notifierTagEvents => 'Tag Events';

  @override
  String get notifierCategoryEvents => 'Category Events';

  @override
  String get notifierLabelEvents => 'Label Events';

  @override
  String get notifierUserSignup => 'When a new user joins your group';

  @override
  String get notifierCreate => 'Create';

  @override
  String get notifierUpdate => 'Update';

  @override
  String get notifierDelete => 'Delete';

  @override
  String get notifierTestSent => 'Test Message Sent';

  @override
  String get adminTitle => 'Admin Settings';

  @override
  String get backupsTitle => 'Backups';

  @override
  String get backupsDescription =>
      'Backups are total snapshots of the database and data directory of the site. This includes all data and cannot be set to exclude subsets of data. You can think of this as a snapshot of Mealie at a specific time. These serve as a database agnostic way to export and import data, or back up the site to an external location.';

  @override
  String get backupCreateHeading => 'Create A Backup';

  @override
  String get backupCreated => 'Backup created successfully';

  @override
  String get backupCreateFailed => 'Error Creating Backup. See Log File';

  @override
  String get backupDelete => 'Delete Backup';

  @override
  String get backupDeleted => 'Backup deleted';

  @override
  String get backupRestore => 'Restore Backup';

  @override
  String get backupRestoreDescription =>
      'Restoring this backup will overwrite all the current data in your database and in the data directory and replace them with the contents of this backup. If the restoration is successful, you will be logged out.';

  @override
  String get backupCannotBeUndone =>
      'This action cannot be undone - use with caution.';

  @override
  String get backupAcknowledge =>
      'I understand that this action is irreversible, destructive and may cause data loss';

  @override
  String get backupRestoreSuccess => 'Restore successful';

  @override
  String get backupRestoreFailed =>
      'Restore failed. Check your server logs for more details';

  @override
  String get maintenanceTitle => 'Maintenance';

  @override
  String get maintenanceSummary => 'Summary';

  @override
  String get maintenanceStorage => 'Storage Details';

  @override
  String get maintenanceDataDirSize => 'Data Directory Size';

  @override
  String get maintenanceCleanableDirs => 'Cleanable Directories';

  @override
  String get maintenanceCleanableImages => 'Cleanable Images';

  @override
  String get maintenanceTempDir => 'Temporary Directory (.temp)';

  @override
  String get maintenanceBackupsDir => 'Backups Directory (backups)';

  @override
  String get maintenanceGroupsDir => 'Groups Directory (groups)';

  @override
  String get maintenanceRecipesDir => 'Recipes Directory (recipes)';

  @override
  String get maintenanceUserDir => 'User Directory (user)';

  @override
  String get maintenanceCleanDirs => 'Clean Directories';

  @override
  String get maintenanceCleanDirsDescription =>
      'Removes all the recipe folders that are not valid UUIDs';

  @override
  String get maintenanceCleanTemp => 'Clean Temporary Files';

  @override
  String get maintenanceCleanTempDescription =>
      'Removes all files and folders in the .temp directory';

  @override
  String get maintenanceCleanImages => 'Clean Images';

  @override
  String get maintenanceCleanImagesDescription =>
      'Removes all the images that don\'t end with .webp';

  @override
  String get maintenanceActions => 'Actions';

  @override
  String get adminConfiguration => 'Configuration';

  @override
  String get adminAppVersion => 'Application Version';

  @override
  String get adminUpToDate => 'Mealie is up to date';

  @override
  String adminVersionOutdated(String current, String latest) {
    return 'Your current version ($current) does not match the latest release. Considering updating to the latest version ($latest).';
  }

  @override
  String get adminBaseUrl => 'Server Side Base URL';

  @override
  String get adminBaseUrlOk => 'Server Side URL does not match the default';

  @override
  String get adminBaseUrlError =>
      '`BASE_URL` is still the default value on API Server. This will cause issues with notifications links generated on the server for emails, etc.';

  @override
  String adminAuthReady(String provider) {
    return '$provider Ready';
  }

  @override
  String adminAuthNotReady(String provider) {
    return '$provider Not Ready';
  }

  @override
  String adminAuthDisabled(String provider) {
    return '$provider Disabled';
  }

  @override
  String adminAuthSuccessText(String provider) {
    return 'Required $provider variables are all set.';
  }

  @override
  String adminAuthErrorText(String provider) {
    return 'Not all $provider values are configured. This can be ignored if you are not using $provider Authentication.';
  }

  @override
  String adminAuthDisabledText(String envVar) {
    return 'To enable set $envVar to true.';
  }

  @override
  String get adminEmailStatus => 'Email Configuration Status';

  @override
  String get adminEmailConfigured => 'Email Configured';

  @override
  String get adminNotReady => 'Not Ready - Check Environmental Variables';

  @override
  String get adminSucceeded => 'Succeeded';

  @override
  String get adminFailed => 'Failed';

  @override
  String get adminSiteStatistics => 'Site Statistics';

  @override
  String get adminUncategorized => 'Uncategorized Recipes';

  @override
  String get adminUntagged => 'Untagged Recipes';

  @override
  String get adminGeneralAbout => 'General About';

  @override
  String get adminVersion => 'Version';

  @override
  String get adminBuild => 'Build';

  @override
  String get adminApplicationMode => 'Application Mode';

  @override
  String get adminProduction => 'Production';

  @override
  String get adminDevelopment => 'Development';

  @override
  String get adminDemoStatus => 'Demo Status';

  @override
  String get adminDemo => 'Demo';

  @override
  String get adminNotDemo => 'Not Demo';

  @override
  String get adminApiPort => 'API Port';

  @override
  String get adminApiDocs => 'API Docs';

  @override
  String get adminDatabaseType => 'Database Type';

  @override
  String get adminDatabaseUrl => 'Database URL';

  @override
  String get adminDefaultGroup => 'Default Group';

  @override
  String get adminDefaultHousehold => 'Default Household';

  @override
  String get adminScraperVersion => 'Recipe Scraper Version';

  @override
  String get adminStatUsers => 'Users';

  @override
  String get adminStatHouseholds => 'Households';

  @override
  String get adminStatGroups => 'Groups';

  @override
  String get recipeDuplicate => 'Duplicate recipe';

  @override
  String get recipeDuplicateAction => 'Duplicate';

  @override
  String get recipeShareLink => 'Share Recipe';

  @override
  String get recipeShareExpiration => 'Expiration Date';

  @override
  String get recipeShareCopied => 'Recipe link copied to clipboard';

  @override
  String get enabledLabel => 'Enabled';

  @override
  String get disabledLabel => 'Disabled';

  @override
  String get testAction => 'Test';

  @override
  String get yesLabel => 'Yes';

  @override
  String get noLabel => 'No';

  @override
  String get downloadAction => 'Download';

  @override
  String get backupUpload => 'Upload';

  @override
  String get zipImportButton => 'Import from Zip';

  @override
  String get zipImportDescription =>
      'Import a single recipe that was exported from another Mealie instance.';

  @override
  String get reportStatus => 'Status';

  @override
  String get reportDate => 'Date';

  @override
  String get recipeActionTitleLabel => 'Title';

  @override
  String get clearAll => 'Clear';

  @override
  String get recipeDataSettingsExplanation =>
      'Settings chosen here, excluding the locked option, will be applied to all selected recipes.';

  @override
  String get adminAllowSignup => 'Allow sign-up';

  @override
  String get adminAllowPasswordLogin => 'Allow password login';

  @override
  String get adminEmailInvalid => 'Please enter a valid email address.';

  @override
  String adminEmailTestResult(String result) {
    return 'Email test: $result';
  }

  @override
  String get adminSendTestEmail => 'Send test email';

  @override
  String get adminTestEmailAddress => 'Recipient';

  @override
  String get backupCreate => 'Create backup';

  @override
  String backupDeleteConfirm(String name) {
    return 'Delete the backup \"$name\"?';
  }

  @override
  String get backupPostgresNote =>
      'If you use PostgreSQL, please read the backup/restore process in the Mealie documentation before restoring.';

  @override
  String get backupUploaded => 'Backup uploaded';

  @override
  String get backupsEmpty => 'No backups yet.';

  @override
  String get bulkImportAddRow => 'Add URL';

  @override
  String get bulkImportStart => 'Start import';

  @override
  String get chooseFileButton => 'Choose file';

  @override
  String get deselectAllAction => 'Deselect all';

  @override
  String get downloadFailed => 'Download failed';

  @override
  String get fileSaved => 'File saved';

  @override
  String get loadFailed => 'Could not load';

  @override
  String get maintenanceActionsWarning =>
      'Maintenance actions are destructive and should be used with caution. Performing any of these actions is irreversible.';

  @override
  String get maintenanceConfirm =>
      'This action is destructive and cannot be undone. Continue?';

  @override
  String get maintenanceDone => 'Done';

  @override
  String get maintenanceFailed => 'Maintenance action failed';

  @override
  String get maintenanceRun => 'Run';

  @override
  String get migrationFailed => 'Migration failed';

  @override
  String get migrationStart => 'Start migration';

  @override
  String get migrationStarted => 'Migration finished — see the report below.';

  @override
  String get moreImportOptions => 'More import options';

  @override
  String notifierDeleteConfirm(String name) {
    return 'Delete the notifier \"$name\"?';
  }

  @override
  String get notifierEdit => 'Edit notifier';

  @override
  String notifierEventCount(int count) {
    return 'Events: $count';
  }

  @override
  String get notifierTestFailed => 'Test message could not be sent';

  @override
  String get notifiersEmpty => 'No notifiers yet.';

  @override
  String recipeActionDeleteConfirm(String name) {
    return 'Delete the recipe action \"$name\"?';
  }

  @override
  String get recipeActionFailed => 'Recipe action failed';

  @override
  String get recipeActionSent => 'Recipe sent';

  @override
  String get recipeActionUrlHint => 'Placeholders';

  @override
  String get recipeActionsDescription =>
      'Recipe actions appear in the menu of every recipe. \"Link\" opens the URL, \"Post\" lets the Mealie server send the recipe to the URL.';

  @override
  String get recipeActionsEmpty => 'No recipe actions yet.';

  @override
  String recipeDataDeleteConfirm(int count) {
    return 'Delete the selected recipes ($count)? This action cannot be undone.';
  }

  @override
  String recipeDataDeleteForbidden(int count) {
    return 'You may not delete $count of the selected recipes (only their creator or an admin can).';
  }

  @override
  String recipeDataDeleted(int count) {
    return 'Recipes deleted: $count';
  }

  @override
  String get recipeDataExportAction => 'Export';

  @override
  String get recipeDataExportDone =>
      'Export created — download it under Data Exports.';

  @override
  String recipeDataExportExpires(String date) {
    return 'expires $date';
  }

  @override
  String get recipeDataExportFailed => 'Export failed';

  @override
  String get recipeDataExportsEmpty => 'No exports available.';

  @override
  String recipeDataUpdated(int count) {
    return 'Recipes updated: $count';
  }

  @override
  String get recipeDuplicated => 'Recipe duplicated';

  @override
  String get recipeExportJson => 'Export as JSON';

  @override
  String get recipeExportZip => 'Export as ZIP (with image)';

  @override
  String get recipeShareCreate => 'Create link';

  @override
  String get recipeShareDescription =>
      'Anyone with the link can view this recipe in the browser — without an account — until it expires.';

  @override
  String get recipeShareEmpty => 'No share links yet.';

  @override
  String recipeShareExpiresAt(String date) {
    return 'Expires $date';
  }

  @override
  String get recipeWebToolsMenu => 'Duplicate, share link & more';

  @override
  String get reload => 'Reload';

  @override
  String get reportDeleteConfirm => 'Delete this report?';

  @override
  String get reportEntries => 'Entries';

  @override
  String get reportFailedEntries => 'Failed';

  @override
  String get reportOnlyFailed => 'Show only failed entries';

  @override
  String get reportStatusFailure => 'Failure';

  @override
  String get reportStatusInProgress => 'In progress';

  @override
  String get reportStatusPartial => 'Partial';

  @override
  String get reportStatusSuccess => 'Success';

  @override
  String get reportsEmpty => 'No reports yet.';

  @override
  String get uploadFailed => 'Upload failed';

  @override
  String webhookDeleteConfirm(String name) {
    return 'Delete the webhook \"$name\"?';
  }

  @override
  String get webhookEdit => 'Edit webhook';

  @override
  String get webhookNew => 'New webhook';

  @override
  String get webhookTestFailed => 'Test could not be started';

  @override
  String get webhookTestSent => 'Test webhook triggered';

  @override
  String get webhookTime => 'Time (local)';

  @override
  String get webhooksEmpty => 'No webhooks yet.';

  @override
  String get zipImportFailed => 'ZIP import failed';

  @override
  String get aiProvidersTitle => 'AI Providers';

  @override
  String get aiProvidersDescription =>
      'Configure AI providers to enable AI-powered features, such as enhanced ingredient parsing, creating recipes from videos, and more!';

  @override
  String get aiProviderSettingsTitle => 'AI Provider Settings';

  @override
  String get aiProvidersList => 'Providers';

  @override
  String get aiProviderCreate => 'Create Provider';

  @override
  String get aiProviderEdit => 'Edit Provider';

  @override
  String get aiDefaultProvider => 'Default Provider';

  @override
  String get aiDefaultProviderDescription => 'Required to enable AI features';

  @override
  String get aiAudioProvider => 'Audio Provider';

  @override
  String get aiAudioProviderDescription =>
      'Enables audio transcription features, such as creating recipes from videos';

  @override
  String get aiImageProvider => 'Image Provider';

  @override
  String get aiImageProviderDescription =>
      'Enables image recognition features, such as creating recipes from images';

  @override
  String get aiProviderName => 'Provider Name';

  @override
  String get aiApiKey => 'API Key';

  @override
  String get aiApiKeyCreateDescription =>
      'Your provider\'s API key for authentication. If your service (e.g. Ollama) doesn\'t use an API key, you still have to put something here.';

  @override
  String get aiApiKeyEditDescription =>
      'Leave this blank unless you want to change it.';

  @override
  String get aiBaseUrl => 'Base URL';

  @override
  String get aiBaseUrlDescription =>
      'If you\'re using OpenAI leave this blank. Must be an OpenAI-compatible endpoint (e.g. \"http://localhost:11434/v1\").';

  @override
  String get aiModel => 'Model';

  @override
  String get aiModelDescription =>
      'Which model your AI provider should use (e.g. \"gpt-5\").';

  @override
  String get aiTimeout => 'Request Timeout (seconds)';

  @override
  String get aiProviderCreated => 'Provider created';

  @override
  String get aiProviderUpdated => 'Provider updated';

  @override
  String get aiProviderDeleted => 'Provider deleted';

  @override
  String get aiProviderCreateFailed => 'Failed to create provider';

  @override
  String get aiProviderUpdateFailed => 'Failed to update provider';

  @override
  String get aiProviderDeleteFailed => 'Failed to delete provider';

  @override
  String get aiRequestHeaders => 'Request Headers';

  @override
  String get aiRequestParams => 'Request Parameters';

  @override
  String get aiNoDefaultWarning =>
      'You have not set a default provider, so AI features are disabled';

  @override
  String get aiTestConnection => 'Test Connection';

  @override
  String get aiTestSucceeded => 'Connection successful';

  @override
  String get aiTestFailed => 'Connection failed';

  @override
  String get aiSupportsImages => 'Supports images';

  @override
  String get aiTextOnly => 'Text-only, can\'t be your image provider';

  @override
  String get debugAiTitle => 'Debug AI Providers';

  @override
  String get debugAiDescription =>
      'Use this page to debug AI providers. You can test your AI connection and see the results here. If you have image services enabled, you can also provide an image.';

  @override
  String get debugParserTitle => 'Parser';

  @override
  String get debugParserDescription =>
      'Mealie uses Conditional Random Fields (CRFs) for parsing and processing ingredients. The model used for ingredients is based off a data set of over 100,000 ingredients from a dataset compiled by the New York Times. Note that as the model is trained in English only, you may have varied results when using the model in other languages. This page is a playground for testing the model.';

  @override
  String get debugIngredientText => 'Ingredient Text';

  @override
  String get debugTryExample => 'Try an example';

  @override
  String debugAverageConfidence(String value) {
    return '$value Confident';
  }

  @override
  String get debugRunTest => 'Run Test';

  @override
  String get debugQuantity => 'Quantity';

  @override
  String get debugUnit => 'Unit';

  @override
  String get debugFood => 'Food';

  @override
  String get debugNote => 'Comment';

  @override
  String get debugGroup => 'Group';

  @override
  String get aiProviderNone => 'None';

  @override
  String aiProviderDeleteConfirm(String name) {
    return 'Delete the provider \"$name\"?';
  }

  @override
  String get aiProvidersEmpty => 'No AI providers yet.';

  @override
  String get aiAdvanced => 'Advanced';

  @override
  String get aiKeyLabel => 'Name';

  @override
  String get aiValueLabel => 'Value';

  @override
  String get debugTitle => 'Debug';

  @override
  String get debugParse => 'Parse';

  @override
  String get debugParseFailed => 'Ingredient could not be parsed';

  @override
  String get debugChooseImage => 'Choose image';

  @override
  String get debugNoImage => 'No image (optional)';

  @override
  String get updateTitle => 'Check for updates';

  @override
  String get updateInstalledVersion => 'Installed version';

  @override
  String get updateLastCheck => 'Last checked';

  @override
  String get updateCheckNow => 'Check now';

  @override
  String get updateChecking => 'Checking for updates…';

  @override
  String get updateUpToDate => 'Mealie Recipes is up to date.';

  @override
  String updateAvailable(String version) {
    return 'Version $version is available';
  }

  @override
  String get updateAvailableDescription =>
      'A new version of Mealie Recipes is available. Nothing is installed until you start the update yourself.';

  @override
  String get updateShow => 'Show update';

  @override
  String get updateLater => 'Later';

  @override
  String updateDownloading(int percent) {
    return 'Downloading … $percent %';
  }

  @override
  String updateReady(String version) {
    return 'Version $version is ready to install';
  }

  @override
  String get updateInstalling =>
      'Installing — the app restarts automatically …';

  @override
  String get updateManual =>
      'The update could not be installed automatically. The disk image has been opened: drag Mealie Recipes into Applications.';

  @override
  String get updateFailed => 'Update failed';

  @override
  String get updateInstallNow => 'Download & install';

  @override
  String get updateRestartNow => 'Install & restart';

  @override
  String get updateAutoTitle => 'Check for updates on start';

  @override
  String get updateAutoDescription =>
      'Only checks and notifies you — you always start the installation yourself.';

  @override
  String get updateBetaTitle => 'Receive beta versions';

  @override
  String get updateBetaDescription =>
      'Also offers pre-release versions for testing. They may still contain bugs.';

  @override
  String get updateNoNotes => 'No release notes.';

  @override
  String get updateSourceHint =>
      'Updates come from the GitHub releases of Mealie Recipes and are only installed if they are signed by the developer (macOS).';

  @override
  String get errorNoConnection =>
      'Can\'t reach your Mealie server. Check your internet connection and the server address.';

  @override
  String get errorTimeout =>
      'The server took too long to respond. Please try again.';

  @override
  String get errorUnauthorized =>
      'Your sign-in has expired or the API token is no longer valid. Please sign in again in the settings.';

  @override
  String get errorServer =>
      'The Mealie server reported an error. Please try again later.';

  @override
  String get errorNotFound =>
      'Not found on the server — it may have been deleted.';

  @override
  String get errorCertificate =>
      'The server\'s security certificate is not trusted.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get offlineLabel => 'Offline';

  @override
  String offlineSince(String time) {
    return 'Offline · last synced $time';
  }

  @override
  String get mealplanEntryActions => 'Meal options';

  @override
  String get mealplanMoveAction => 'Move';

  @override
  String get mealplanMoveTitle => 'Move meal';

  @override
  String get mealplanMoveDate => 'Date';

  @override
  String mealplanMovedTo(String date) {
    return 'Moved to $date';
  }

  @override
  String get mealplanShowWeek => 'Show';

  @override
  String get mealplanMoveFailed => 'Could not move the meal';

  @override
  String get recentlyViewedTitle => 'Recently viewed';

  @override
  String get recentlyViewedEmpty => 'Recipes you open will appear here.';

  @override
  String get recentlyViewedClear => 'Clear history';

  @override
  String get recentlyViewedClearMessage =>
      'The list of recently viewed recipes on this device will be cleared. The recipes themselves stay.';

  @override
  String get recentlyViewedClearConfirm => 'Clear';

  @override
  String get duplicatesTitle => 'Duplicate finder';

  @override
  String get duplicatesScanning => 'Searching for duplicate recipes…';

  @override
  String get duplicatesNone => 'No duplicate recipes found.';

  @override
  String duplicatesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count possible duplicates found.',
      one: '1 possible duplicate found.',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesIntro => 'Tap the recipe that should stay, then merge.';

  @override
  String get duplicatesReasonSource => 'Same source';

  @override
  String get duplicatesReasonName => 'Same name';

  @override
  String duplicatesReasonSimilar(int percent) {
    return 'Similar · $percent % same ingredients';
  }

  @override
  String get duplicatesKeeps => 'Stays';

  @override
  String get duplicatesWillBeDeleted => 'Will be deleted';

  @override
  String get duplicatesMerge => 'Merge';

  @override
  String get duplicatesNotDuplicate => 'Not a duplicate';

  @override
  String get duplicatesMergeTitle => 'Merge recipes?';

  @override
  String duplicatesMergeMessage(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other recipes will be deleted',
      one: '1 other recipe will be deleted',
    );
    return '\"$name\" stays. $_temp0.\n\nCategories, tags, tools, notes, planned meals of your household and your favorite are moved over. Comments, timeline and attachments of the deleted recipes are lost.';
  }

  @override
  String get duplicatesMerged => 'Recipes merged';

  @override
  String duplicatesIngredientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients',
      one: '1 ingredient',
    );
    return '$_temp0';
  }

  @override
  String duplicatesResetIgnored(int count) {
    return 'Show hidden pairs again ($count)';
  }

  @override
  String get duplicatesRescan => 'Search again';

  @override
  String get duplicatesOpenRecipe => 'Open recipe';

  @override
  String get duplicatesMergeNoEditHint =>
      'You may not edit the recipe that stays (someone else\'s recipe that is locked or from another household). Its categories, tags, tools and notes therefore stay as they are; only planned meals and your favorite are moved over.';

  @override
  String get recipeOtherHouseholdHint =>
      'From another household – editing is locked there';

  @override
  String foodsSavedAsNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new foods were',
      one: '1 new food was',
    );
    return 'Saved. $_temp0 kept as an ingredient note – creating foods needs the \"User can manage foods, tags, and categories\" permission in Mealie.';
  }

  @override
  String get a11yRemove => 'Remove';

  @override
  String get a11yDecrease => 'Less';

  @override
  String get a11yIncrease => 'More';

  @override
  String get a11yShowPassword => 'Show password';

  @override
  String get a11yHidePassword => 'Hide password';

  @override
  String get a11yClearSearch => 'Clear search';

  @override
  String get notesQueuedOffline =>
      'Offline – the note will be sent as soon as the server is reachable again.';

  @override
  String get timelineQueuedOffline =>
      'Offline – it will be added to the timeline as soon as the server is reachable again.';

  @override
  String get syncSectionName => 'Renamed';

  @override
  String get pendingRecipesDiscard => 'Discard';

  @override
  String get undo => 'Undo';

  @override
  String timerStoppedSnack(String name) {
    return 'Timer \"$name\" stopped';
  }

  @override
  String get cookFriendsEndConfirm =>
      'End the session for everyone? All guests will be disconnected.';

  @override
  String get weekStartSyncHint =>
      'Saved in Mealie – applies to your whole household, also in the web app.';

  @override
  String get weekStartNoPermission =>
      'Set in Mealie by your household. Only members who may manage the household can change it.';

  @override
  String get assetsUnsupported329 =>
      'Mealie supports PDF, images, videos (MP4, MOV, WebM), audio (MP3, M4A), Word/ODT/RTF, TXT, MD, CSV and JSON.';

  @override
  String get assetsRecordVideo => 'Record video';

  @override
  String get assetsChooseVideo => 'Choose video';

  @override
  String get shoppingSearchHint => 'Search this list';

  @override
  String get shoppingSearchNoMatches => 'No items match your search.';

  @override
  String get mealplanServingsTitle => 'Planned servings';

  @override
  String get mealplanServingsHint =>
      'Only for this meal plan entry — the recipe itself stays unchanged. Opening the recipe and adding it to the shopping list use these servings.';

  @override
  String get calendarFeedTitle => 'Subscribe to calendar';

  @override
  String get calendarFeedSubtitle =>
      'Show the meal plan in Google, Apple or any other calendar';

  @override
  String get calendarFeedDescription =>
      'Subscribe to your household\'s meal plan from Google Calendar, Apple Calendar, Home Assistant or any other app that supports iCal links. Anyone with the link can see your meal plan.';

  @override
  String get calendarFeedOff =>
      'The calendar link is turned off for your household.';

  @override
  String get calendarFeedAskManager =>
      'Ask someone who can manage your household to turn it on.';

  @override
  String get calendarFeedTurnOn => 'Turn on';

  @override
  String get calendarFeedTurnOff => 'Turn off';

  @override
  String get calendarFeedReset => 'Reset link';

  @override
  String get calendarFeedResetHint =>
      'Resetting or turning off the link stops existing subscriptions from updating.';

  @override
  String get calendarFeedIncludeNotes => 'Include notes';

  @override
  String get calendarFeedTimesHint =>
      'Tap a meal to set its time. Meals without a time are shown as all-day events.';

  @override
  String get calendarFeedMealTypes => 'Meal Type';

  @override
  String get calendarFeedSubscribe => 'Subscribe in calendar';

  @override
  String get calendarFeedNoApp =>
      'No calendar app could be opened. Copy the link and add it to your calendar as a subscription.';

  @override
  String get calendarFeedPublicHint =>
      'The link works without signing in — only share it with people who may see your meal plan.';

  @override
  String get recipeShareLinkMenu => 'Share link & QR code';

  @override
  String get recipeShareShowQr => 'Show QR Code';

  @override
  String get recipeShareScanQr =>
      'Scan with a phone camera to open this recipe';

  @override
  String get recipeShareQrShare => 'Share image';

  @override
  String get recipeShareQrFailed => 'Could not create the QR code image';

  @override
  String get mealplanSettingsTitle => 'Meal Plan Settings';

  @override
  String get mealDiceRulesTitle => 'Dice rules';

  @override
  String saveAsNewFood(String name) {
    return 'Save \"$name\" as a new food';
  }

  @override
  String get shoppingMoreOptions => 'More options';

  @override
  String get shoppingFewerOptions => 'Fewer options';

  @override
  String nameAlreadyExists(String name) {
    return 'Already exists: $name';
  }

  @override
  String aliasBelongsTo(String alias, String name) {
    return '\"$alias\" already belongs to \"$name\" — better merge the two.';
  }

  @override
  String get recipeMatchTitle => 'Recipe Match';

  @override
  String get recipeMatchShuffle => 'Shuffle';

  @override
  String recipeMatchCardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes in the deck',
      one: '1 recipe in the deck',
    );
    return '$_temp0';
  }

  @override
  String get recipeMatchNext => 'Next';

  @override
  String get recipeMatchKeep => 'Onto the tray';

  @override
  String get recipeMatchKept => 'Put on the tray';

  @override
  String get recipeMatchAnyTime => 'Any duration';

  @override
  String recipeMatchMaxTime(int minutes) {
    return '≤ $minutes min';
  }

  @override
  String get recipeMatchEmpty => 'No matching recipes';

  @override
  String get recipeMatchEmptyHint => 'Change the filters or clear the tray.';

  @override
  String get recipeMatchResetFilters => 'Reset filters';

  @override
  String get recipeMatchFlipHint => 'Tap: ingredients · instructions';

  @override
  String get recipeMatchFlipBack => 'Flip back';

  @override
  String get recipeMatchOpenRecipe => 'Full recipe';

  @override
  String get recipeMatchOnHand => 'on hand';

  @override
  String get recipeMatchTray => 'Tray';

  @override
  String get recipeMatchTrayEmpty => 'Still empty – drag a card down';

  @override
  String recipeMatchTrayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '1 recipe',
    );
    return '$_temp0';
  }

  @override
  String get recipeMatchClear => 'Clear';

  @override
  String get recipeMatchTrayHint =>
      'Stays until you clear it – even when you close the deck.';

  @override
  String get recipeMatchRemove => 'Remove from tray';

  @override
  String get recipeMatchToMealplan => 'Add to meal plan';

  @override
  String get recipeMatchToShopping => 'Ingredients to shopping list';

  @override
  String get recipeMatchSelectIngredients => 'Select ingredients';

  @override
  String get recipeMatchNoList => 'Select a shopping list first.';

  @override
  String get recipeMatchList => 'List';

  @override
  String get recipeMatchOnHandHint =>
      'Ingredients on hand are already deselected.';

  @override
  String recipeMatchAddCount(int selected, int total) {
    return 'Add $selected of $total ingredients';
  }

  @override
  String get recipeMatchNoDay => 'No day yet – stays on the tray';

  @override
  String recipeMatchAddMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count meals',
      one: 'Add 1 meal',
    );
    return '$_temp0';
  }

  @override
  String recipeMatchMealsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals added',
      one: '1 meal added',
    );
    return '$_temp0';
  }

  @override
  String get recipeMatchSwipeUp => 'Swipe up to open the tray';

  @override
  String get weekPlannerTitle => 'Plan the week';

  @override
  String get weekPlannerStepDays => 'Days';

  @override
  String get weekPlannerStepPrefs => 'Preferences';

  @override
  String get weekPlannerStepPreview => 'Preview';

  @override
  String get weekPlannerDaysTitle => 'Which meals should the app fill?';

  @override
  String get weekPlannerDaysHint =>
      'Tap the cells. Anything already planned stays as it is.';

  @override
  String get weekPlannerPresetWeekdays => 'Weekdays';

  @override
  String get weekPlannerPlanned => 'planned';

  @override
  String get weekPlannerMoreMeals => 'Show more meals';

  @override
  String get weekPlannerFewerMeals => 'Fewer meals';

  @override
  String weekPlannerMealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals',
      one: '1 meal',
    );
    return '$_temp0';
  }

  @override
  String get weekPlannerPrefsTitle => 'What should the app look out for?';

  @override
  String get weekPlannerPrefsHint =>
      'All optional – without a choice it picks a colourful mix of your recipes.';

  @override
  String get weekPlannerQuick => 'Quick on weekdays';

  @override
  String weekPlannerQuickSub(int minutes) {
    return 'Mon–Fri at most $minutes min';
  }

  @override
  String get weekPlannerStale => 'Long-uncooked first';

  @override
  String get weekPlannerStaleSub =>
      'based on \"Last cooked\" and the meal plan';

  @override
  String get weekPlannerFavorites => 'Plan favorites more often';

  @override
  String get weekPlannerFavoritesSub => 'hearted and highly rated recipes';

  @override
  String get weekPlannerVariety => 'Variety';

  @override
  String get weekPlannerVarietySub => 'no category twice in a row';

  @override
  String get weekPlannerOnlyFrom => 'Only from';

  @override
  String get weekPlannerDiceRules => 'Use dice rules';

  @override
  String get weekPlannerDiceRulesSub =>
      'your choice per meal from the Meal Plan Settings';

  @override
  String weekPlannerMatching(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matching recipes',
      one: '1 matching recipe',
    );
    return '$_temp0';
  }

  @override
  String weekPlannerForMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count meals',
      one: 'for 1 meal',
    );
    return '$_temp0';
  }

  @override
  String get weekPlannerSuggest => 'Suggest';

  @override
  String get weekPlannerPreviewHint =>
      'The dice swaps, the lock keeps. Hold a dish and drag it onto another day to swap them.';

  @override
  String get weekPlannerRerollAll => 'Reroll all';

  @override
  String get weekPlannerReroll => 'Reroll';

  @override
  String get weekPlannerLock => 'Lock';

  @override
  String get weekPlannerUnlock => 'Unlock';

  @override
  String get weekPlannerReasonNever => 'never cooked';

  @override
  String get weekPlannerReasonStale => 'not cooked in a while';

  @override
  String get weekPlannerReasonFavorite => 'Favorite';

  @override
  String get weekPlannerNoMatch => 'No matching recipe';

  @override
  String get weekPlannerThenShopping =>
      'Then choose ingredients for the shopping list';

  @override
  String get weekPlannerMostlyEmpty => 'Week almost empty';

  @override
  String weekPlannerMostlyEmptySub(int free, int total) {
    return '$free of $total days still free – fill them in three steps.';
  }

  @override
  String get previousWeek => 'Previous week';

  @override
  String get nextWeek => 'Next week';

  @override
  String get weekPlannerAllDays => 'All days';

  @override
  String get weekPlannerWeekend => 'Weekend';

  @override
  String get weekPlannerDinners => 'Dinners';

  @override
  String get weekPlannerLunches => 'Lunches';

  @override
  String get weekPlannerAllMeals => 'All meals';

  @override
  String get mealplanDayEmpty => 'Nothing planned';

  @override
  String get mealplanDropHere => 'Drop here';

  @override
  String mealplanDayKcal(String kcal) {
    return '$kcal kcal per serving';
  }

  @override
  String mealplanDayKcalPartial(String kcal) {
    return 'at least $kcal kcal per serving';
  }

  @override
  String get globalSearchHint => 'Search recipes, items, features …';

  @override
  String get globalSearchIntro =>
      'Search for recipes, shopping list items, foods and cookbooks – and for features and settings of the app, e.g. \"list\".';

  @override
  String get globalSearchFunctions => 'Features';

  @override
  String globalSearchNoResults(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get searchClear => 'Clear search';

  @override
  String get recipeMatchPlanWeek => 'Plan the week with these recipes';

  @override
  String get weekPlannerReasonTray => 'from the tray';

  @override
  String get emptyBrowseRecipes => 'Browse recipes';

  @override
  String get mealplanWeekShopping => 'Ingredients for this week';

  @override
  String get globalSearchActions => 'Actions';

  @override
  String globalSearchAddToList(String text) {
    return 'Add \"$text\" to the shopping list';
  }

  @override
  String globalSearchAdded(String text) {
    return '\"$text\" added';
  }

  @override
  String get globalSearchImportUrl => 'Import recipe from this address';

  @override
  String get homeContinueCooking => 'Continue cooking';

  @override
  String homeCookingStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get homeCookingPrep => 'Preparation';

  @override
  String get homeCookingAlmostDone => 'Almost done';

  @override
  String get homeCookingContinue => 'continue';

  @override
  String get paneSelectRecipe => 'Choose a recipe on the left.';

  @override
  String get mealplanDragRecipeHint => 'Drag a recipe onto a day to plan it.';

  @override
  String get desktopDropUnsupported =>
      'These files can\'t be added as attachments.';

  @override
  String desktopDropUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attachments added',
      one: '1 attachment added',
    );
    return '$_temp0';
  }

  @override
  String get desktopDropAsAttachment => 'Drop to add as attachment';

  @override
  String get printAction => 'Print';

  @override
  String get mealplanPrintWeek => 'Print week';

  @override
  String get mealplanEntryCooked => 'Cooked';

  @override
  String get recipeSearchClear => 'Clear search';

  @override
  String get organizerShowRecipes => 'Show recipes';

  @override
  String globalSearchShowAllRecipes(int count) {
    return 'Show all $count recipes';
  }

  @override
  String get unnamedEntry => '(no name)';

  @override
  String get mealplanWholeWeek => 'For the whole week';

  @override
  String get mealplanWholeWeekDropHint =>
      'Drop a meal here to plan it for the whole week.';

  @override
  String get mealplanMovedToWholeWeek => 'Planned for the whole week';

  @override
  String get mealplanCookToday => 'Cooking it today';

  @override
  String get mealplanPlanWholeWeek => 'Plan for the whole week';

  @override
  String mealplanPlanWholeWeekRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get calendarFeedDuration => 'Length (minutes)';

  @override
  String get calendarFeedEventDetails => 'Event Details';

  @override
  String calendarFeedEventDetailsHint(String fields) {
    return 'Customize how meals show up in your calendar. Merge fields: $fields';
  }

  @override
  String get calendarFeedEventTitle => 'Event Title';

  @override
  String get calendarFeedEventDescription => 'Event Description';

  @override
  String get calendarFeedEventDetailsWarning =>
      'Changing these changes the calendar link — if you\'ve already subscribed, subscribe again with the new link.';

  @override
  String get stepDurationMinutes => 'Duration (minutes)';

  @override
  String stepDurationSaved(String duration) {
    return 'Saved duration: $duration. Editing replaces it with whole minutes.';
  }

  @override
  String get sortTotalTimeShort => 'Shortest total time';

  @override
  String get sortTotalTimeLong => 'Longest total time';

  @override
  String recipeCreatedBy(String name) {
    return 'Created by $name';
  }

  @override
  String get timelineReplacePhoto => 'Replace photo';

  @override
  String get pasteRecipeTitle => 'Paste recipe';

  @override
  String get pasteRecipeDescription =>
      'Paste a recipe as JSON (schema.org) or a web page\'s HTML source.';

  @override
  String get pasteRecipeDescription330 =>
      'Paste a recipe exported from Mealie (JSON) — it is imported with its full structure: foods, units and step links. JSON (schema.org) and a web page\'s HTML source work too.';

  @override
  String get pasteRecipeHint => 'Paste JSON or HTML here';

  @override
  String get pasteRecipeButton => 'Paste recipe';

  @override
  String get pasteRecipeImport => 'Import';

  @override
  String get aiPromptsTitle => 'AI Prompts';

  @override
  String get aiPromptsTeaser =>
      'Customize the instructions Mealie gives your AI provider — for all tasks or for each one.';

  @override
  String get aiPromptsDescription =>
      'Customize the instructions Mealie gives your AI provider for each task. Mealie\'s prompts are written in English, but that doesn\'t change the language of your recipes: they keep the language of their source unless you choose to translate them. You can write your own instructions in any language.';

  @override
  String get aiPromptsGlobal => 'Instructions for All Prompts';

  @override
  String get aiPromptsGlobalDescription =>
      'Added to every prompt that produces recipe data, such as building recipes, parsing ingredients, and translating. System prompts aren\'t affected.';

  @override
  String get aiPromptsGlobalPlaceholder => 'e.g. Always use metric units.';

  @override
  String get aiPromptsList => 'Prompts';

  @override
  String get aiPromptSystem => 'System';

  @override
  String get aiPromptSystemDescription =>
      'This is a system prompt. It transcribes your source material as faithfully as possible before it\'s turned into a recipe, so the instructions for all prompts aren\'t added to it. Changing it usually isn\'t necessary, and can make imports less reliable.';

  @override
  String get aiPromptAppended => 'Appended';

  @override
  String get aiPromptOverridden => 'Overridden';

  @override
  String get aiPromptModeDefault => 'Default';

  @override
  String get aiPromptModeAppend => 'Append';

  @override
  String get aiPromptModeOverride => 'Override';

  @override
  String get aiPromptAppendDescription =>
      'These instructions are added to Mealie\'s prompt, and take priority wherever the two conflict.';

  @override
  String get aiPromptOverrideDescription =>
      'Your prompt replaces Mealie\'s prompt entirely, so future updates to Mealie\'s prompt won\'t apply to it. Any data the task needs, such as your list of units, is still added after your prompt.';

  @override
  String get aiPromptDefaultChanged =>
      'Mealie\'s prompt has changed since you overrode it. Compare it with yours, or switch back to the default to use the new version.';

  @override
  String get aiPromptViewDefault => 'View Default Prompt';

  @override
  String get aiPromptHideDefault => 'Hide Default Prompt';

  @override
  String get aiPromptSaved => 'Prompt saved';

  @override
  String get aiPromptSaveFailed => 'Failed to save prompt';

  @override
  String get aiPromptTitleBuildRecipe => 'Build Recipe';

  @override
  String get aiPromptTitleParseIngredients => 'Parse Ingredients';

  @override
  String get aiPromptTitleRecipeVideo => 'Recipe from Video';

  @override
  String get aiPromptTitleOrganizers => 'Assign Organizers';

  @override
  String get aiPromptTitleTranslate => 'Translate Recipe';

  @override
  String get aiPromptTitleCompileSource => 'Read Source Material';

  @override
  String get aiPromptTitleTranscribe => 'Transcribe Audio';

  @override
  String get aiPromptDescBuildRecipe =>
      'Turns the source material read from a webpage, photo, or text into a structured recipe.';

  @override
  String get aiPromptDescParseIngredients =>
      'Used by the AI ingredient parser to split each ingredient into its quantity, unit, food, and note.';

  @override
  String get aiPromptDescRecipeVideo =>
      'Turns a video\'s transcript and caption into a recipe.';

  @override
  String get aiPromptDescOrganizers =>
      'Picks the tags, categories, and tools for an imported recipe.';

  @override
  String get aiPromptDescTranslate =>
      'Translates an imported recipe into the language you choose.';

  @override
  String get aiPromptDescCompileSource =>
      'Reads webpages, photos, and text into a plain-text record of the recipe.';

  @override
  String get aiPromptDescTranscribe =>
      'Transcribes audio when your audio provider can\'t transcribe it directly.';

  @override
  String get mealplanNoteHint => 'Note (optional)';

  @override
  String get mealplanEditTitle => 'Edit entry';

  @override
  String get mealplanEntryTitleLabel => 'Title';

  @override
  String get mealplanEntryNoteLabel => 'Note';

  @override
  String mealplanCreateRecipe(String name) {
    return 'New recipe \"$name\"';
  }

  @override
  String get mealplanCreateRecipeSubtitle =>
      'Creates an empty recipe, plans it and opens the editor';

  @override
  String get importOptionsTitle => 'Import options';

  @override
  String get importOptionsHint =>
      'How much Mealie’s AI does on your server when importing. Every extra step is its own AI request – the fewer, the faster.';

  @override
  String get importTranslateTitle => 'Translate recipe';

  @override
  String get importOrganizersTitle => 'Categories & tags';

  @override
  String get importOrganizersCreate => 'Add new';

  @override
  String get importOrganizersExisting => 'Existing only';

  @override
  String get importOrganizersNone => 'None';

  @override
  String get importOrganizersCreateHint =>
      'AI assigns tags, categories and tools and creates missing ones.';

  @override
  String get importOrganizersExistingHint =>
      'AI only uses tags, categories and tools that already exist.';

  @override
  String get importOrganizersNoneHint =>
      'The recipe is imported without tags, categories and tools. Mealie still runs this step, so the import doesn\'t get faster.';

  @override
  String get importStarting => 'Sending to server…';

  @override
  String get importRunning => 'Importing recipe…';

  @override
  String get aiImagesRunning => 'The AI is reading the pages…';

  @override
  String get importStreamPhotosTitle => 'Photo import with live progress';

  @override
  String get importStreamPhotosHint =>
      'Shows each step and keeps the connection open during long imports. Turn off to upload in a single request as before – e.g. if your proxy blocks streaming.';

  @override
  String get weekPlannerDiceRulesMealieSub =>
      'your household\'s Mealie rules (meal plan settings)';

  @override
  String get syncStarted =>
      'Reloading recipes, images and lists from the server…';

  @override
  String get syncDone => 'Everything is up to date';

  @override
  String get recipeReloaded => 'Recipe reloaded';

  @override
  String get logoutTitle => 'Sign out / switch user';

  @override
  String get logoutConfirm =>
      'Recipes, lists and changes not yet synced are removed from this device. Your app settings and the server address stay, so you only need to sign in again.';

  @override
  String get reloadRecipe => 'Reload from server';

  @override
  String get wifiServerTitle => 'Different address on Wi-Fi';

  @override
  String get wifiServerHint =>
      'For the same server under a second address, e.g. the local IP at home and ZeroTier, Tailscale or a domain on the go. On the Wi-Fi below the app uses this address automatically, everywhere else the server URL above.';

  @override
  String get wifiSsidLabel => 'Wi-Fi name';

  @override
  String get wifiServerUrl => 'Address on this Wi-Fi';

  @override
  String get wifiUseCurrent => 'Use current Wi-Fi';

  @override
  String get wifiNameUnavailable =>
      'Couldn’t read the Wi-Fi name. Connect to the Wi-Fi and allow location access – Android and iOS only reveal the Wi-Fi name with it.';

  @override
  String wifiServerActive(String ssid) {
    return 'Active: address on Wi-Fi “$ssid”';
  }

  @override
  String wifiServerStandardActive(String ssid) {
    return 'Active: server URL (not on “$ssid”)';
  }

  @override
  String get wifiServerRemove => 'Remove';

  @override
  String get switchUserTitle => 'Switch user';

  @override
  String switchUserBody(String name) {
    return '$name stays saved on this device – with all recipes, lists and changes not yet synced. You can switch back via your profile picture or the sign-in page.';
  }

  @override
  String get allowBiometricTitle => 'Switch back with device unlock';

  @override
  String get allowBiometricHint =>
      'Face ID, fingerprint or device PIN instead of the password. Anyone who can unlock this device can then open this account.';

  @override
  String get allow => 'Allow';

  @override
  String unlockAccountReason(String name) {
    return 'Switch to $name';
  }

  @override
  String signInAs(String name) {
    return 'Sign in as $name';
  }

  @override
  String wrongAccountError(String name) {
    return 'That’s the account “$name”. Please sign in with the saved account.';
  }

  @override
  String get accountSaveOffline =>
      'The account can’t be saved right now – the server isn’t reachable.';

  @override
  String get signOutRemoveTitle => 'Sign out and remove';

  @override
  String get signOutRemoveConfirm =>
      'This account and all its data on this device (recipes, lists, changes not yet synced) are removed. Your app settings stay.';

  @override
  String get removeSavedAccount => 'Remove from this device';

  @override
  String removeSavedAccountConfirm(String name) {
    return 'Remove “$name” and all its saved data from this device? Changes not yet synced will be lost.';
  }

  @override
  String get savedAccountsTitle => 'Saved accounts';

  @override
  String get addAccount => 'Add another account';

  @override
  String get biometricOff => 'Stop using device unlock';

  @override
  String get orNewAccount => 'Or sign in with another account:';

  @override
  String get importVideoTitle => 'Video links';

  @override
  String get importVideoFast => 'Fast';

  @override
  String get importVideoThorough => 'Thorough (AI)';

  @override
  String get importVideoFastHint =>
      'Mealie transcribes the video and builds the recipe with a single AI request – usually much faster. No translation and no categories/tags. You can still switch AI on per import.';

  @override
  String get importVideoThoroughHint =>
      'The AI switch turns on automatically for video links: several AI steps, with translation and categories/tags as set above. Takes longer.';

  @override
  String get importPresetFast => 'Fast';

  @override
  String get importPresetThorough => 'Thorough';

  @override
  String get importPresetCustom => 'Custom';

  @override
  String get importPresetFastTitle =>
      'As few AI steps as possible – the shortest wait';

  @override
  String get importPresetFastVideo =>
      'Video links: Mealie transcribes the video and builds the recipe with a single AI request (the AI switch stays off).';

  @override
  String get importPresetFastTranslate =>
      'No translation – the recipe stays in its original language.';

  @override
  String get importPresetFastOrganizers =>
      'Only existing categories and tags are assigned, no new ones are created.';

  @override
  String get importPresetThoroughTitle =>
      'Mealie’s full AI import – takes longer, gets the most out';

  @override
  String get importPresetThoroughVideo =>
      'Video links are imported with AI automatically – in several steps (compile the source, build the recipe, …).';

  @override
  String get importPresetThoroughTranslate =>
      'The recipe is translated into the import language below if it’s written in another language.';

  @override
  String get importPresetThoroughOrganizers =>
      'Matching categories and tags are assigned; missing ones are created.';

  @override
  String get importPresetCustomTitle => 'Set each option yourself';

  @override
  String get importPresetCustomBody =>
      'Start from what your previous choice did and change only what you need – e.g. fast video imports but with translation.';

  @override
  String get sidebarPinHint =>
      'Tip: press and hold a tile and drag it onto the sidebar to pin it there.';

  @override
  String get sidebarDropHere => 'Drop here';

  @override
  String sidebarShortcutTitle(String name) {
    return 'Shortcut for “$name”';
  }

  @override
  String sidebarShortcutPrompt(String modifier) {
    return 'Now press the key combination you want, including $modifier.';
  }

  @override
  String get sidebarShortcutTaken => 'This combination is already in use.';

  @override
  String get sidebarShortcutNone => 'No shortcut';

  @override
  String get sidebarShortcutChange => 'Change shortcut';

  @override
  String get sidebarUnpin => 'Remove from sidebar';

  @override
  String sidebarFull(int count) {
    return 'The sidebar is full – at most $count entries of your own.';
  }

  @override
  String get tabletSidebar => 'Sidebar in landscape';

  @override
  String get tabletSidebarSubtitle =>
      'Shows the navigation on the left instead of at the bottom when the tablet is held sideways';

  @override
  String get filterDateCreated => 'Date Created';

  @override
  String get filterDateUpdated => 'Date Updated';

  @override
  String get errorUploadTooLarge =>
      'The file is too large for this Mealie server. The server\'s upload limit can be raised with MAX_UPLOAD_SIZE_MB.';

  @override
  String get recipeDownloadPdfMealie => 'Download PDF (Mealie layout)';

  @override
  String get mealplanNoteMore => 'Show more…';

  @override
  String get mealplanNoteLess => 'Show less';

  @override
  String get ingredientCommonlySubstitutedWith => 'Commonly substituted with';

  @override
  String requiresMealieVersion(String version) {
    return 'Requires Mealie $version or newer.';
  }

  @override
  String get apiTokensTitle => 'API Tokens';

  @override
  String get apiTokensDescription =>
      'Manage your API Tokens for access from external applications.';

  @override
  String get apiTokenNameLabel => 'Token Name';

  @override
  String get apiTokenGenerate => 'Generate';

  @override
  String get apiTokensActive => 'ACTIVE TOKENS';

  @override
  String get apiTokenCopyWarning =>
      'Copy this token for use with an external application. This token will not be viewable again.';

  @override
  String get apiTokenThisApp => 'Used by this app';

  @override
  String get apiTokenThisAppHint =>
      'This token keeps the app signed in and can’t be deleted here.';

  @override
  String apiTokenDeleteConfirm(String name) {
    return 'Delete token “$name”? Apps using it lose access immediately.';
  }

  @override
  String get apiTokensEmpty => 'No tokens yet.';

  @override
  String apiTokenCreatedOn(String date) {
    return 'Created on $date';
  }

  @override
  String get apiTokenCopied => 'Token copied';

  @override
  String get qfOpHasNoValue => 'has no value';

  @override
  String get qfOpHasValue => 'has a value';

  @override
  String get ratingHouseholdAverage => 'household avg.';

  @override
  String get stepLinkedNotes => 'Linked notes';

  @override
  String get noteFallbackTitle => 'Note';

  @override
  String get aiPromptTitleEnrichInstructions => 'Add Step Details';

  @override
  String get aiPromptDescEnrichInstructions =>
      'Links each step of an imported recipe to the ingredients and notes it uses, and picks out its duration and heading.';

  @override
  String get loginAccountLocked => 'Account Locked. Please try again later';

  @override
  String get loginPasswordDisabled =>
      'Password login is disabled on this server. Use an API token instead.';

  @override
  String get unitSystemTitle => 'Units';

  @override
  String get unitSystemAsWritten => 'As written';

  @override
  String get unitSystemMetric => 'Metric';

  @override
  String get unitSystemMetricHint => 'Metric (g, ml)';

  @override
  String get unitSystemImperial => 'Imperial';

  @override
  String get unitSystemImperialHint => 'Imperial (cups, oz)';

  @override
  String get unitSystemHint =>
      'Display only – the recipe itself stays unchanged. Like the Mealie web app, the choice applies to all recipes on this device.';

  @override
  String get unitSystemUnavailable =>
      'None of this recipe\'s units can be converted. Conversion needs a standardization on the unit in Mealie (Foods & Units → unit → Standardization).';

  @override
  String get shoppingCheckAll => 'Check All Items';

  @override
  String get shoppingFullscreen => 'Full screen';

  @override
  String get shoppingFullscreenExit => 'Exit full screen';

  @override
  String get shoppingUncheckAll => 'Uncheck All Items';

  @override
  String get shoppingDeleteChecked => 'Delete Checked';

  @override
  String get shoppingCheckAllConfirm =>
      'Are you sure you want to check all items?';

  @override
  String get shoppingUncheckAllConfirm =>
      'Are you sure you want to uncheck all items?';

  @override
  String shoppingItemCheckedOff(String item) {
    return 'Checked off $item';
  }

  @override
  String get updateGithubUnavailable =>
      'GitHub is not responding right now. Please try again in a few minutes.';

  @override
  String get recipeMatchActionOnKeep => 'When keeping';

  @override
  String get recipeMatchActionOnSkip => 'When skipping';

  @override
  String get recipeMatchActionNone => 'None';

  @override
  String get recipeMatchActionsHint =>
      'Mealie runs the chosen action every time you put a recipe on the tray or skip it. Undo within 5 seconds cancels it.';

  @override
  String recipeMatchActionsNoPost(String type) {
    return 'Your household has no recipe action of type “$type” yet.';
  }

  @override
  String get importParseAfterTitle => 'Parse recipe ingredients after import';

  @override
  String get importParseAfterHint =>
      'Opens the ingredient parser right after the import. AI import saves ingredients as plain text in the note field.';

  @override
  String get selectDocument => 'Document';

  @override
  String get documentTooLarge => 'The file is too large (max 10 MB).';

  @override
  String get documentUnsupported =>
      'This file type isn\'t supported. Allowed: PDF, Word (DOCX), ODT, RTF, TXT, Markdown, HTML.';

  @override
  String get uploadOpenAIHintDocuments =>
      'Alternatively upload photos or a document of a recipe (PDF, Word, ODT, text). Mealie reads the document directly. If the recipe spans several pages or files, just add several — they are analyzed together by AI.';

  @override
  String get mealplanReorderConflict =>
      'The meal plan was changed in the meantime and has been reloaded. Please try again.';

  @override
  String get mealplanReorderFailed => 'Could not change the order';

  @override
  String get aiEnrichNonAiImports => 'Enrich Non-AI Imports';

  @override
  String get aiEnrichNonAiImportsDescription =>
      'Uses AI to improve recipes imported without it, such as linking ingredients to steps and suggesting tags';

  @override
  String get shoppingPickListTitle => 'Add to which list?';

  @override
  String get shoppingPerIngredientListHint =>
      'Tap the list icon next to an ingredient to send it to a different list.';

  @override
  String get moveToListAction => 'Move to another list';

  @override
  String get moveToListTitle => 'Move to which list?';

  @override
  String movedToList(String list) {
    return 'Moved to $list';
  }

  @override
  String get moveToListOffline => 'Moving needs an internet connection.';

  @override
  String get finderOnHandModeHint =>
      'Nothing selected – showing recipes you can make with your ingredients on hand. Select ingredients or tools to search for something specific.';
}
