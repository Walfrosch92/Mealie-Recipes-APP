// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get endCookingMode => 'Finalizar modo cocina';

  @override
  String get endCookingModeConfirm =>
      '¿Seguro que quieres finalizar el modo cocina?';

  @override
  String endCookingModeConfirmAll(int count) {
    return 'Esto finalizará las $count recetas del modo cocina. ¿Continuar?';
  }

  @override
  String get addTimer => 'Añadir temporizador';

  @override
  String get recipeFinished => 'Tu plato está listo.';

  @override
  String get bonAppetit => '¡Buen provecho!';

  @override
  String get prepareIngredients => 'Prepara los siguientes ingredientes';

  @override
  String prepareIngredientsFor(String servings) {
    return 'Prepara los siguientes ingredientes para $servings porciones';
  }

  @override
  String get next => 'Siguiente';

  @override
  String get navHome => 'Home';

  @override
  String get homeCookToday => 'Cocina hoy';

  @override
  String get homeSuggestion => 'Sugerencia';

  @override
  String get homeQuickAccess => 'Acceso rápido';

  @override
  String get homePlanned => 'Planificado';

  @override
  String get favorite => 'Favorito';

  @override
  String get navSettings => 'Ajustes';

  @override
  String homeWelcomeName(Object name) {
    return 'Bienvenido $name,';
  }

  @override
  String get homeWelcomeApp => 'a Mealie Recipes 👋';

  @override
  String get theme => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get accentColor => 'Color de acento';

  @override
  String get textSize => 'Tamaño del texto';

  @override
  String get textSizeDefault => 'Predeterminado';

  @override
  String accentColorName(String color) {
    String _temp0 = intl.Intl.selectLogic(
      color,
      {
        'red': 'Rojo',
        'pink': 'Rosa',
        'purple': 'Morado',
        'blue': 'Azul',
        'teal': 'Turquesa',
        'green': 'Verde',
        'graphite': 'Grafito',
        'custom': 'Color personalizado',
        'other': 'Naranja',
      },
    );
    return '$_temp0';
  }

  @override
  String get accentCustomHue => 'Tono';

  @override
  String get accentCustomSaturation => 'Saturación';

  @override
  String get accentCustomHint =>
      'El brillo se ajusta automáticamente para que el texto siga siendo legible.';

  @override
  String get recipes => 'Recetas';

  @override
  String get shoppingList => '🛒 Lista de compras';

  @override
  String get mealplan => 'Plan de comidas';

  @override
  String get settings => '⚙️ Ajustes';

  @override
  String get searchRecipe => 'Buscar receta...';

  @override
  String get loadingRecipe => 'Cargando receta...';

  @override
  String get errorLoadingRecipe => 'No se pudo cargar la receta.';

  @override
  String get noRecipesForCategory => 'No hay recetas para este filtro.';

  @override
  String get resetFilter => 'Restablecer filtro';

  @override
  String get allCategories => 'Todas las categorías';

  @override
  String get all => 'Todas';

  @override
  String get sortRecipes => 'Ordenar recetas';

  @override
  String get refreshRecipes => 'Actualizar';

  @override
  String get sortNameAZ => 'Nombre A–Z';

  @override
  String get sortNameZA => 'Nombre Z–A';

  @override
  String get sortDateNewest => 'Más recientes primero';

  @override
  String get sortDateOldest => 'Más antiguas primero';

  @override
  String get sortPrepTimeShort => 'Menor tiempo de preparación';

  @override
  String get sortPrepTimeLong => 'Mayor tiempo de preparación';

  @override
  String get sortRatingHighest => 'Mayor puntuación';

  @override
  String get sortRatingLowest => 'Menor puntuación';

  @override
  String get details => 'Detalles';

  @override
  String get ingredients => 'Ingredientes';

  @override
  String get instructions => 'Instrucciones';

  @override
  String get tags => 'Etiquetas';

  @override
  String get notes => 'Notas';

  @override
  String get addNote => 'Añadir nota';

  @override
  String get editNote => 'Editar nota';

  @override
  String get noteTitleHint => 'Título (opcional)';

  @override
  String get noteTextHint => 'Texto de la nota';

  @override
  String get deleteNoteTitle => '¿Eliminar nota?';

  @override
  String get deleteNoteMessage => 'Esta nota se eliminará de forma permanente.';

  @override
  String get servings => 'Porciones';

  @override
  String get planMeal => 'Planificar comida';

  @override
  String get addAllIngredients => 'Añadir todos los ingredientes';

  @override
  String get addSelectedIngredients => 'Añadir ingredientes seleccionados';

  @override
  String get addIngredientsMessage =>
      'Los ingredientes se han añadido a la lista de compras.';

  @override
  String addIngredientsFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron añadir $count ingredientes.',
      one: 'No se pudo añadir 1 ingrediente.',
    );
    return '$_temp0';
  }

  @override
  String get cookbooks => 'Recetarios';

  @override
  String get cookbooksEmpty =>
      'Aún no hay recetarios. Toca «+» arriba a la derecha para crear uno.';

  @override
  String get cookbookNoMatches => 'Ninguna receta coincide con este filtro.';

  @override
  String get cookbookCreateTitle => 'Crear recetario';

  @override
  String get cookbookEditTitle => 'Editar recetario';

  @override
  String get cookbookNameLabel => 'Nombre del recetario';

  @override
  String get cookbookFilterSectionTitle => 'Añadir recetas automáticamente';

  @override
  String get cookbookFieldTools => 'Utensilios';

  @override
  String get cookbookFieldUsers => 'Usuarios';

  @override
  String get cookbookOpIsOneOf => 'es uno de';

  @override
  String get cookbookOpIsNotOneOf => 'no es ninguno de';

  @override
  String get cookbookOpContainsAll => 'contiene todos';

  @override
  String get cookbookSelectValues => 'Seleccionar valores';

  @override
  String get cookbookFilterOptionsUnavailable => 'No hay opciones disponibles';

  @override
  String get cookbookAddFilterField => 'Añadir campo';

  @override
  String get cookbookPublicLabel => 'Recetario público';

  @override
  String get cookbookPublicSubtitle =>
      'Visible para otros hogares del servidor';

  @override
  String get cookbookRawModeEnter => 'Editar como texto';

  @override
  String get cookbookRawModeExit => 'Volver al asistente';

  @override
  String get cookbookRawModeHint =>
      'Modo experto de esta app: edita el filtro directamente como texto. Útil cuando un filtro existente no se pudo descomponer en filas simples.';

  @override
  String get cookbookRawModeUnparseable =>
      'Este texto no coincide con el formato simple de filas — se mantiene como texto.';

  @override
  String get saveFailed => 'Error al guardar';

  @override
  String get search => 'Buscar';

  @override
  String get apply => 'Aplicar';

  @override
  String get setupCachingTitle => 'Cargando tus recetas';

  @override
  String get setupCachingSubtitle =>
      'Tus recetas se están preparando para el uso sin conexión. Según la cantidad, puede tardar un momento.';

  @override
  String get setupCachingDone => '¡Todo listo!';

  @override
  String get setupTipsHeader => '¿Sabías que…?';

  @override
  String get setupFinish => '¡Vamos!';

  @override
  String get setupSkipCaching => 'Continuar en segundo plano';

  @override
  String get setupTip1 =>
      'Puedes importar recetas desde un enlace, una foto o un PDF — con el mosaico Importar de la pantalla de inicio.';

  @override
  String get setupTip2 =>
      'El modo cocina mantiene la pantalla encendida, te guía paso a paso y detecta temporizadores en el texto automáticamente.';

  @override
  String get setupTip3 =>
      'La lista de compras también funciona sin conexión — los cambios se sincronizan automáticamente cuando el servidor está disponible.';

  @override
  String get setupTip4 =>
      'Mantén pulsado un mosaico de la pantalla de inicio para reordenar el acceso rápido.';

  @override
  String get setupTip5 =>
      'Encuentra tus recetarios de Mealie en el mosaico Recetarios — también sin conexión.';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get save => 'Guardar';

  @override
  String get done => 'Listo';

  @override
  String get close => 'Cerrar';

  @override
  String get add => 'Añadir';

  @override
  String get send => 'Enviar';

  @override
  String get retry => 'Reintentar';

  @override
  String get confirmDeleteTitle => '¿Eliminar receta?';

  @override
  String get confirmDeleteMessage => 'Esta acción no se puede deshacer.';

  @override
  String get sendToDevice => 'Enviar al dispositivo';

  @override
  String get timerFinished => '¡Temporizador finalizado!';

  @override
  String get timer => 'Temporizador';

  @override
  String get newTimer => 'Nuevo temporizador';

  @override
  String get timerNamePlaceholder => 'Nombre del temporizador';

  @override
  String get durationLabel => 'Duración';

  @override
  String get start => 'Iniciar';

  @override
  String get stop => 'Detener';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Reanudar';

  @override
  String get finished => '¡Terminado!';

  @override
  String stepNumber(int number) {
    return 'Paso $number';
  }

  @override
  String get minAbbreviation => 'min';

  @override
  String get cookingMode => 'Modo cocina';

  @override
  String get endAll => 'Terminar todo';

  @override
  String get end => 'Terminar';

  @override
  String get noActiveTimers => 'Sin temporizadores activos';

  @override
  String get noActiveRecipes => 'Sin recetas activas';

  @override
  String get startRecipeToCook =>
      'Abre una receta y pulsa el botón de modo cocina.';

  @override
  String get browseRecipes => 'Explorar recetas';

  @override
  String get cookFriends => 'Cocinar con amigos';

  @override
  String get cookingModeAddRecipe => 'Agregar receta';

  @override
  String get cookingModeAddRecipeSearchHint => 'Buscar recetas';

  @override
  String get cookFriendsCode => 'Código de sesión';

  @override
  String get cookFriendsJoin => 'Unirse a sesión';

  @override
  String get cookFriendsHost => 'Organizar sesión';

  @override
  String get cookFriendsHostNotFound =>
      'Anfitrión no encontrado. Asegúrate de que ambos dispositivos estén en la misma Wi-Fi y que el acceso a la red local esté permitido.';

  @override
  String get cookFriendsConnectionFailed =>
      'Error de conexión. Inténtalo de nuevo.';

  @override
  String get cookFriendsEnterCode => 'Introducir código';

  @override
  String cookFriendsConnected(int count) {
    return 'Conectado: $count invitados';
  }

  @override
  String get joinSession => 'Unirse a sesión';

  @override
  String get hostEndedSessionMessage => 'El anfitrión ha terminado la sesión.';

  @override
  String get addItem => 'Añadir artículo';

  @override
  String get itemNote => 'Nombre del artículo';

  @override
  String get unlabeledCategory => 'Sin categoría';

  @override
  String get archivedLists => '📦 Compras archivadas';

  @override
  String get postimportAction => 'Después de importar';

  @override
  String get postimportHint =>
      'Elige qué debe ocurrir en la app de origen (Recordatorios / Google Tasks) con las entradas importadas.';

  @override
  String get postimportLeave => 'Solo añadir';

  @override
  String get postimportComplete => 'Marcar como completado';

  @override
  String get postimportCompleteDelete => 'Marcar y eliminar';

  @override
  String get postimportFailed =>
      'El procesamiento posterior en la app de origen falló. Los artículos se añadieron a Mealie de todos modos.';

  @override
  String get syncChangesTitle => 'Sincronizar cambios';

  @override
  String get syncSectionChecked => 'Marcado';

  @override
  String get syncSectionQuantity => 'Cantidad';

  @override
  String get syncSectionCategory => 'Categoría';

  @override
  String get syncSectionAdditions => 'Recién añadidos';

  @override
  String get syncLocalLabel => 'Local';

  @override
  String get syncServerLabel => 'Servidor';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get offlineBadge => 'Sin conexión';

  @override
  String get mealplanTitle => '📅 Plan de comidas';

  @override
  String get breakfast => 'Desayuno';

  @override
  String get lunch => 'Comida principal';

  @override
  String get dinner => 'Cena';

  @override
  String get addMealEntry => 'Añadir comida';

  @override
  String get selectRecipe => 'Seleccionar receta';

  @override
  String get importRecipe => 'Importar receta';

  @override
  String get url => 'URL';

  @override
  String get importLanguage => 'Idioma para OCR';

  @override
  String get setupTitle => 'Bienvenido a Mealie Recipes';

  @override
  String get setupSubtitle => 'Configura tu servidor Mealie.';

  @override
  String get serverUrl => 'URL del servidor';

  @override
  String get serverUrlPlaceholder => 'https://mealie.ejemplo.com';

  @override
  String get apiToken => 'Token API';

  @override
  String get apiTokenPlaceholder => 'Tu token API';

  @override
  String get householdId => 'Hogar';

  @override
  String get householdIdPlaceholder => 'Family';

  @override
  String get shoppingListId => 'ID de lista de compras';

  @override
  String get setupHouseholdListTitle => 'Hogar y lista de la compra';

  @override
  String get shoppingListLabel => 'Lista de la compra';

  @override
  String get setupHouseholdManualHint =>
      'No se pudieron cargar los hogares; introduce el nombre manualmente.';

  @override
  String get setupExactTitle => 'Cantidades en la lista de la compra';

  @override
  String get setupExactBody =>
      'En la mayoría de los países no se compra al gramo: en el carrito acaba 1 paquete de mantequilla, no 200 g. Por eso, en el modo sencillo la app convierte las cantidades de las recetas en «1×». En el modo exacto se mantienen cantidad y unidad tal como en la web de Mealie, también al escribir artículos nuevos (p. ej., «200 g de mantequilla»). Puedes cambiarlo en cualquier momento en los ajustes.';

  @override
  String get setupExactSimpleTitle => 'Modo sencillo (1×)';

  @override
  String get setupExactSimpleBody =>
      'Los ingredientes llegan a la lista como «1× artículo», ideal para marcarlos rápido al comprar.';

  @override
  String get setupExactExactTitle => 'Cantidades exactas';

  @override
  String get setupExactExactBody =>
      'Los artículos aparecen con cantidad y unidad, p. ej., «200 g de mantequilla», igual que en la web.';

  @override
  String get connect => 'Conectar';

  @override
  String connectionError(String error) {
    return 'Error de conexión: $error';
  }

  @override
  String get optionalHeaders =>
      'Cabeceras HTTP opcionales (para proxy inverso)';

  @override
  String get settingsTitle => '⚙️ Ajustes';

  @override
  String get settingsSaved => 'Ajustes guardados';

  @override
  String get securitySettings => 'Seguridad';

  @override
  String get showRecipeImages => 'Mostrar imágenes';

  @override
  String get apiVersion => 'Versión API';

  @override
  String get language => 'Idioma';

  @override
  String get biometricLock => 'Bloqueo biométrico';

  @override
  String get biometricLockDescription =>
      'Desbloquear la app con datos biométricos';

  @override
  String get enableLogging => 'Activar registro';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get setupContinue => 'Continuar';

  @override
  String get back => 'Atrás';

  @override
  String get setupConnectStep => 'Conéctate a tu servidor';

  @override
  String get resetSettings => 'Restablecer ajustes';

  @override
  String get resetSettingsConfirm => '¿Restablecer todos los ajustes?';

  @override
  String get guestMode => 'Modo invitado';

  @override
  String get appVersion => 'Versión';

  @override
  String get leftoverFinder => 'Buscador de recetas';

  @override
  String get addIngredient => 'Añadir ingrediente';

  @override
  String get biometricPrompt => 'Autenticación para Mealie Recipes';

  @override
  String get biometricFailed => 'Autenticación fallida';

  @override
  String get pendingRecipesTitle => 'Recetas recibidas';

  @override
  String pendingRecipesFrom(Object names) {
    return 'De $names';
  }

  @override
  String get pendingRecipesOpenCooking => 'Abrir modo cocina';

  @override
  String get dismiss => 'Cerrar';

  @override
  String get editRecipe => 'Editar receta';

  @override
  String get recipeName => 'Nombre de la receta';

  @override
  String get prepTime => 'Tiempo de preparación (min)';

  @override
  String get cookTime => 'Tiempo de cocción (min)';

  @override
  String get totalTime => 'Tiempo total (min)';

  @override
  String get recipeServings => 'Porciones';

  @override
  String get rating => 'Puntuación';

  @override
  String get addIngredientLine => 'Añadir ingrediente';

  @override
  String get addInstruction => 'Añadir paso';

  @override
  String get removeIngredient => 'Eliminar ingrediente';

  @override
  String get removeInstruction => 'Eliminar paso';

  @override
  String get ingredientName => 'Ingrediente';

  @override
  String get ingredientQuantity => 'Cantidad';

  @override
  String get ingredientUnit => 'Unidad';

  @override
  String get ingredientNote => 'Nota';

  @override
  String get instructionText => 'Texto del paso';

  @override
  String get categories => 'Categorías';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get saveSuccess => 'Receta guardada.';

  @override
  String get newCategory => 'Nueva categoría';

  @override
  String get newTag => 'Nueva etiqueta';

  @override
  String get setRating => 'Establecer puntuación';

  @override
  String get homeWelcome => '¡Bienvenido a Mealie Recipes! 👋';

  @override
  String homeWelcomeNamed(String name) {
    return '¡Bienvenido $name, a Mealie Recipes! 👋';
  }

  @override
  String get shopping => 'Compras';

  @override
  String get planning => 'Planificación';

  @override
  String get other => 'Otros';

  @override
  String get addRecipe => '➕ Añadir receta';

  @override
  String get completeShopping => 'Completar Compra';

  @override
  String get shoppingCompleted => 'Compra Completada';

  @override
  String get shoppingCompletedSubtitle => '¡Todo en el carrito! 🎉';

  @override
  String get shoppingOfflineNoCache => 'Sin conexión – lista no guardada';

  @override
  String get shoppingOfflineNoCacheSubtitle =>
      'Todavía no hay artículos de esta lista guardados en este dispositivo. Se cargará en cuanto vuelvas a estar en línea.';

  @override
  String get essensplan => '📅 Plan de comidas';

  @override
  String get resteverwertung => '🥗 Buscador de recetas';

  @override
  String get copyCode => 'Copiar Código';

  @override
  String get shareLink => 'Compartir Enlace';

  @override
  String get connectedFriends => 'Amigos Conectados';

  @override
  String get waitingForFriends => 'Esperando amigos...';

  @override
  String get sessionCode => 'CÓDIGO DE SESIÓN';

  @override
  String get loading => 'Cargando...';

  @override
  String get urlInvalidScheme => 'La URL debe comenzar con http:// o https://';

  @override
  String get urlAddScheme => 'Añadir https://';

  @override
  String get addItemPlaceholder => 'Agregar artículo...';

  @override
  String get completedItems => 'Completado';

  @override
  String get completeShoppingTitle => '¿Completar compra?';

  @override
  String get completeShoppingMessage => '¿Eliminar artículos completados?';

  @override
  String get recipeListTitle => '📖 Recetas';

  @override
  String get importRecipeTitle => 'Subir nueva receta';

  @override
  String get uploadRecipeUrl => 'Importar por URL';

  @override
  String get uploadRecipeUrlHint =>
      'Introduce la URL para guardarla en tu servidor';

  @override
  String get uploadOpenAI => 'Importar archivo con OpenAI';

  @override
  String get uploadOpenAIHint =>
      'También puedes subir fotos o un PDF de una receta. Si la receta ocupa varias páginas, añade varias: se analizan juntas con IA.';

  @override
  String get takePhoto => 'Cámara';

  @override
  String get cameraPermissionDenied =>
      'Sin acceso a la cámara. Permítelo en los ajustes del sistema para fotografiar recetas.';

  @override
  String get cameraUnavailable =>
      'No hay cámara disponible en este dispositivo.';

  @override
  String get selectPhoto => 'Fotos';

  @override
  String get selectPdf => 'PDF';

  @override
  String get openAIHintTitle => 'Info de análisis';

  @override
  String get openAIHintBody =>
      'El análisis usa la API de OpenAI. Asegúrate de tener configurada tu clave API en Mealie.';

  @override
  String get allDeleteConfirm => 'Eliminar todo';

  @override
  String get entriesInOtherWeeks => 'Hay entradas en otras semanas';

  @override
  String get availableWeeks => 'Semanas disponibles:';

  @override
  String get currentWeek => 'Semana actual';

  @override
  String get weekAbbreviation => 'Sem.';

  @override
  String get today => 'Hoy';

  @override
  String get selectDate => 'Seleccionar fecha';

  @override
  String get selectedRecipe => 'Receta seleccionada';

  @override
  String get confirmMeal => 'Planificar comida';

  @override
  String get searchRecipes => 'Buscar recetas';

  @override
  String get addCustomMeal => 'Añadir comida personalizada';

  @override
  String get diceModeButton => 'Sortear recetas al azar';

  @override
  String get diceModeTitle => '3 sugerencias aleatorias';

  @override
  String get diceBackToSearch => 'Volver a la búsqueda';

  @override
  String get diceNotEnoughRecipes =>
      'No hay suficientes recetas para el modo aleatorio (mínimo 3)';

  @override
  String get entrySingular => 'entrada';

  @override
  String get entriesPlural => 'entradas';

  @override
  String get deleteAllConfirmTitle => '¿Eliminar todo?';

  @override
  String get deleteAllConfirmMessage =>
      '¿Quieres eliminar todas las compras archivadas?';

  @override
  String get uploadFromUrlButton => 'Importar receta desde URL';

  @override
  String get shareLinkImportHint =>
      'Enlace compartido de Mealie: la receta se copia en tu propio grupo. Los ingredientes llegan como texto y se pueden analizar después.';

  @override
  String get shareLinkImportButton => 'Guardar en mis recetas';

  @override
  String get shareLinkImportInvalid =>
      'Este enlace compartido no es válido o ha caducado.';

  @override
  String get shareLinkImportSameGroup =>
      'Esta receta ya está en tu grupo; se abrirá.';

  @override
  String get uploadingImage => 'Subiendo...';

  @override
  String get uploadErrorTitle => 'Error al subir';

  @override
  String get uploadSuccessTitle => 'Subida correcta';

  @override
  String get editImportedRecipeQuestion =>
      '¿Quieres editar la nueva receta ahora?';

  @override
  String get notNow => 'Ahora no';

  @override
  String get pdfTooLarge => 'El archivo PDF es demasiado grande (máx. 10 MB).';

  @override
  String get invalidUrl => 'URL no válida. Introduce una URL HTTP(S) válida.';

  @override
  String get cookWithFriends => 'Cocinar con amigos';

  @override
  String get cookFriendsSubtitle =>
      'Invita a un amigo a cocinar juntos esta receta';

  @override
  String get copied => 'Copiado';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get startCooking => 'Empezar a cocinar';

  @override
  String get uploadToOwnServer => 'Guardar en mi servidor';

  @override
  String get uploadingRecipe => 'Subiendo receta…';

  @override
  String get recipeUploadedToOwnServer => 'Receta guardada en tu servidor';

  @override
  String get recipeUploadFailed => 'Error al subir';

  @override
  String get allowGuestSaveRecipes =>
      'Permitir que los invitados guarden recetas en su propio servidor';

  @override
  String get appIcon => 'Icono de la app';

  @override
  String get name => 'Nombre';

  @override
  String get color => 'Color';

  @override
  String get randomColor => 'Color aleatorio';

  @override
  String get createFailed => 'No se pudo crear';

  @override
  String get deleteFailed => 'No se pudo eliminar';

  @override
  String deleteOrganizerConfirm(String name) {
    return '¿Eliminar «$name»? También se elimina del servidor.';
  }

  @override
  String get connectionSection => 'Conexión';

  @override
  String get token => 'Token';

  @override
  String get advancedOptions => 'Opciones avanzadas';

  @override
  String get mealieApiVersion => 'Versión de la API de Mealie';

  @override
  String get sendOptionalHeaders => 'Enviar cabeceras opcionales';

  @override
  String get offlineRecipeImages => 'Guardar imágenes de recetas sin conexión';

  @override
  String get offlineRecipeImagesHint =>
      'Descarga todas las imágenes de recetas al dispositivo, incluidas las de los pasos y las notas, para mostrarlas sin conexión. Las colecciones grandes pueden ocupar varios cientos de MB. Al desactivarlo se borran las imágenes guardadas.';

  @override
  String offlineRecipeImagesStatus(int count, int total, String size) {
    return 'Guardadas: $count/$total · $size';
  }

  @override
  String get offlineRecipeImagesDisableConfirm =>
      '¿Eliminar todas las imágenes de recetas guardadas?';

  @override
  String headerNameLabel(int n) {
    return 'Nombre de cabecera $n';
  }

  @override
  String headerValueLabel(int n) {
    return 'Valor de cabecera $n';
  }

  @override
  String get value => 'Valor';

  @override
  String get personalization => 'Personalización';

  @override
  String get showRecipeImagesSubtitle =>
      'Muestra imágenes en la lista de recetas';

  @override
  String get exactQuantities => 'Añadir cantidades exactas';

  @override
  String get exactQuantitiesSubtitle =>
      'Los ingredientes y artículos escritos conservan cantidad y unidad (p. ej., 200 g de mantequilla) en lugar de 1x por artículo';

  @override
  String get remindToShop => 'Recuérdame ir de compras';

  @override
  String get remindToShopSubtitle =>
      'Te avisa cuando estás cerca de un lugar guardado y tu lista de la compra tiene artículos pendientes, incluso con la app cerrada';

  @override
  String get shoppingReminderAddLocation => 'Añadir ubicación';

  @override
  String get shoppingReminderMaxLocations =>
      'Máximo de 3 ubicaciones alcanzado';

  @override
  String get shoppingReminderLocationServiceDisabled =>
      'El servicio de ubicación está desactivado en este dispositivo';

  @override
  String get shoppingReminderPermissionTitle =>
      'Se necesita acceso a la ubicación';

  @override
  String get shoppingReminderPermissionMessage =>
      'Para avisarte cerca de una tienda, se necesita acceso a la ubicación “Siempre” — incluso con la app cerrada. Actívalo en Ajustes.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get shoppingReminderLocationName => 'Nombre';

  @override
  String get shoppingReminderUseCurrentLocation => 'Usar ubicación actual';

  @override
  String get shoppingReminderOrAddress => 'o introduce una dirección';

  @override
  String get shoppingReminderAddress => 'Dirección';

  @override
  String get shoppingReminderAddressPlaceholder => 'Calle, ciudad';

  @override
  String get shoppingReminderSearchAddress => 'Buscar';

  @override
  String get shoppingReminderLocationFailed =>
      'No se pudo determinar tu ubicación';

  @override
  String get shoppingReminderAddressNotFound => 'Dirección no encontrada';

  @override
  String get ratingFailed =>
      'No se pudo guardar la puntuación; inténtalo de nuevo.';

  @override
  String get lastCooked => 'Última vez cocinado';

  @override
  String get syncLastCooked => 'Actualizar «última vez cocinado»';

  @override
  String get syncLastCookedSubtitle =>
      'Guarda la fecha de hoy y una entrada en la cronología, como en la web de Mealie.';

  @override
  String get developer => 'Desarrollador';

  @override
  String get enableLoggingSubtitle =>
      'Registra logs de print/errores (últimas 500 líneas)';

  @override
  String get entriesLabel => 'Entradas';

  @override
  String get fileSize => 'Tamaño del archivo';

  @override
  String get showAction => 'Mostrar';

  @override
  String get copy => 'Copiar';

  @override
  String logsWithCount(int count) {
    return 'Logs ($count)';
  }

  @override
  String get noLogs => 'No hay logs disponibles';

  @override
  String get logsTitle => 'Logs';

  @override
  String get required => 'Obligatorio';

  @override
  String get connectionFailedCheck =>
      'Conexión fallida. Comprueba la URL y el token.';

  @override
  String get username => 'Usuario';

  @override
  String get password => 'Contraseña';

  @override
  String get setupPasswordHint =>
      'Tu contraseña no se guarda — la app te conecta una vez y genera un token de API a partir de ella (igual que en Perfil → Tokens de API en la web).';

  @override
  String get loginAndConnect => 'Iniciar sesión y conectar';

  @override
  String get loginInvalidCredentials => 'Usuario o contraseña incorrectos.';

  @override
  String get apiTokenSaveHint =>
      'Token aplicado — toca «Guardar cambios» abajo.';

  @override
  String get renewApiToken => 'Renovar token de API';

  @override
  String get setupAuthChoiceTitle => '¿Cómo quieres iniciar sesión?';

  @override
  String get authModePasswordTitle => 'Que la app cree una clave de API por mí';

  @override
  String get authModePasswordSubtitle =>
      'Inicia sesión con usuario y contraseña — la app genera un token automáticamente.';

  @override
  String get authModeTokenTitle => 'Ya tengo una clave de API';

  @override
  String get authModeTokenSubtitle =>
      'Copiada del perfil de Mealie (Perfil → Tokens de API).';

  @override
  String keyN(int n) {
    return 'Clave $n';
  }

  @override
  String valueN(int n) {
    return 'Valor $n';
  }

  @override
  String get openCookingMode => 'Abrir modo de cocina';

  @override
  String activeRecipes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas activas',
      one: '1 receta activa',
    );
    return '$_temp0';
  }

  @override
  String get reparseIngredients => 'Reanalizar ingredientes';

  @override
  String get reparseIngredientsSubtitle =>
      'Separar cantidad/unidad/ingrediente (p. ej. «200 g harina»)';

  @override
  String get reparseDone => 'Ingredientes separados: pulsa «Guardar cambios»';

  @override
  String get tagsAndCategories => 'Etiquetas, categorías y utensilios';

  @override
  String get tapToAddPhoto => 'Toca para añadir foto';

  @override
  String get descriptionLabel => 'Descripción';

  @override
  String get searchingDevices => 'Buscando dispositivos en la misma Wi-Fi…';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get importReminders => 'Importar recordatorios';

  @override
  String get importGoogleTasks => 'Importar Google Tasks';

  @override
  String get noTaskLists => 'No se encontraron listas de tareas';

  @override
  String get noReminderLists => 'No se encontraron listas de recordatorios';

  @override
  String importCount(int count) {
    return 'Importar $count';
  }

  @override
  String get noIngredientsToLink => 'Aún no hay ingredientes para vincular';

  @override
  String get importLanguageSubtitle =>
      'Idioma de las recetas importadas desde una foto o un PDF';

  @override
  String get importLanguageSearch => 'Buscar idioma';

  @override
  String get importLanguageFollowApp => 'Igual que el idioma de la app';

  @override
  String get importLanguageNoMatch => 'No se encontró ningún idioma';

  @override
  String get setupImportLanguageTitle => 'Importación de recetas con IA';

  @override
  String get setupImportLanguageBody =>
      'Las fotos y los PDF se pueden convertir en recetas mediante IA. Elige el idioma en el que deben quedar: útil si tu lengua materna no está disponible como idioma de la app. Puedes cambiarlo más tarde en los ajustes.';

  @override
  String get setupImportLanguageSearchHint =>
      'Usa el buscador de la lista para encontrar idiomas que la interfaz de la app no ofrece.';

  @override
  String get setupCachingKeepOpenTitle => 'Mantén la app abierta';

  @override
  String get setupCachingKeepOpenBody =>
      'La carga se ejecuta en primer plano. Deja la app abierta hasta que termine: si la cierras o cambias de app demasiado tiempo, el proceso se interrumpe y volverá a empezar más tarde.';

  @override
  String get supportContact => 'Contactar con soporte';

  @override
  String get supportDialogMessage =>
      'Describe tu problema y te responderemos. El registro ayuda mucho a localizar el fallo: puedes adjuntarlo como archivo de texto.';

  @override
  String get supportWithoutLogs => 'Sin registro';

  @override
  String get supportWithLogs => 'Adjuntar registro';

  @override
  String get supportMailSubject => 'Mealie Recipes — Soporte';

  @override
  String get supportMailHint => 'Describe aquí tu problema:';

  @override
  String get supportLogsEmpty =>
      'El registro está vacío. Activa el registro, reproduce el problema y envíalo después.';

  @override
  String supportAddressCopied(String email) {
    return 'Dirección copiada: $email';
  }

  @override
  String supportNoMailApp(String email) {
    return 'No hay ninguna app de correo configurada; dirección copiada: $email. Elige otra app para escribirnos.';
  }

  @override
  String get createRecipeFromImages => 'Crear receta';

  @override
  String imagePagesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas seleccionadas',
      one: '1 página seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get imagePagesHint =>
      'La primera imagen será la imagen principal de la receta. Mantén pulsada una página para reordenarla.';

  @override
  String get mainImageBadge => 'Principal';

  @override
  String maxImagesReached(int max) {
    return 'Máximo $max imágenes por receta.';
  }

  @override
  String get removePage => 'Quitar página';

  @override
  String get preparingPdf => 'Procesando PDF...';

  @override
  String get recipeOptionsTitle => 'Opciones';

  @override
  String get exportAsPdf => 'Exportar como PDF';

  @override
  String get generatingPdf => 'Generando PDF…';

  @override
  String get pdfExportFailed => 'No se pudo exportar el PDF';

  @override
  String get recipeTime => 'Tiempo';

  @override
  String get addIngredientSection => 'Añadir sección';

  @override
  String get aiImportToggle => 'Analizar con IA';

  @override
  String get aiImportToggleHint =>
      'También para vídeos de recetas (YouTube, Instagram, TikTok …) y páginas que la importación normal no puede leer. Requiere un proveedor de IA en tu servidor Mealie; para vídeos, además un proveedor de audio.';

  @override
  String get aiImportButton => 'Importar con IA';

  @override
  String get aiImportRunning =>
      'La IA está analizando el enlace … con vídeos puede tardar unos minutos.';

  @override
  String get aiImportFailed =>
      'La importación con IA ha fallado. Revisa los ajustes de IA de tu servidor Mealie.';

  @override
  String get stepHeadingLabel => 'Título del paso (opcional)';

  @override
  String get linkedRecipeLabel => 'Receta enlazada';

  @override
  String get toolsTitle => 'Utensilios';

  @override
  String get toolsOtherSection => 'Otros utensilios';

  @override
  String get prepareTools => 'Prepara los siguientes utensilios';

  @override
  String get newTool => 'Nuevo utensilio';

  @override
  String get renameAction => 'Renombrar';

  @override
  String get organizerEmpty =>
      'Aún no hay entradas. Toca «+» arriba a la derecha para crear una.';

  @override
  String organizerRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas',
      one: '1 receta',
      zero: 'Sin recetas',
    );
    return '$_temp0';
  }

  @override
  String get toolOnHand => 'Disponible';

  @override
  String get mealDiceSettingsHint =>
      'Elige categorías y etiquetas para cada comida. Al tirar el dado solo se sugieren recetas que tengan al menos una de ellas. La misma selección puede usarse en varias comidas.';

  @override
  String get mealDiceSettingsNoneHint =>
      'No hay nada seleccionado para esta comida: el dado elige automáticamente por categorías como «Desayuno», «Almuerzo» o «Cena».';

  @override
  String get mealDiceAutoHintTitle => 'Selección automática';

  @override
  String get mealDiceAutoHintBody =>
      'Todavía no hay categorías ni etiquetas para esta comida. Por eso el dado busca categorías como «Desayuno», «Almuerzo» o «Cena» y completa con otras recetas.\n\nPara elegir las tuyas: en el plan de comidas, toca la rueda dentada junto a «+».';

  @override
  String get dontShowAgain => 'No volver a mostrar';

  @override
  String get mealDiceNoMatches =>
      'Ninguna receta coincide con las categorías y etiquetas elegidas para esta comida.';

  @override
  String mealDiceFewMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo $count recetas coinciden',
      one: 'Solo 1 receta coincide',
    );
    return '$_temp0';
  }

  @override
  String get commentsTitle => 'Comentarios';

  @override
  String get commentHint => 'Escribe un comentario…';

  @override
  String get commentSaveFailed => 'No se pudo guardar el comentario.';

  @override
  String get commentDeleteConfirm => '¿Eliminar este comentario?';

  @override
  String get cookingDoneCommentLabel => 'Comentario (opcional)';

  @override
  String get cookingDoneCommentHint =>
      '¿Qué tal salió? Consejos para la próxima vez…';

  @override
  String get nutritionTitle => 'Información nutricional';

  @override
  String get nutritionPerServing => 'por porción';

  @override
  String get nutritionCalories => 'Calorías';

  @override
  String get nutritionFat => 'Grasas';

  @override
  String get nutritionSaturatedFat => 'Grasas saturadas';

  @override
  String get nutritionTransFat => 'Grasas trans';

  @override
  String get nutritionUnsaturatedFat => 'Grasas insaturadas';

  @override
  String get nutritionCholesterol => 'Colesterol';

  @override
  String get nutritionSodium => 'Sodio';

  @override
  String get nutritionCarbohydrates => 'Carbohidratos';

  @override
  String get nutritionFiber => 'Fibra';

  @override
  String get nutritionSugar => 'Azúcar';

  @override
  String get nutritionProtein => 'Proteínas';

  @override
  String get timelineTitle => 'Cronología';

  @override
  String get timelineMadeThis => 'Lo hice';

  @override
  String timelineUserMadeThis(String name) {
    return '$name hizo esto';
  }

  @override
  String get timelineEmpty => 'Todavía no hay entradas en la cronología.';

  @override
  String get timelineDate => 'Fecha';

  @override
  String get timelineNoteHint => 'Nota (opcional)';

  @override
  String get timelineAddPhoto => 'Añadir foto';

  @override
  String get timelineRemovePhoto => 'Quitar foto';

  @override
  String get timelineSaved => 'Añadido a la cronología';

  @override
  String get timelineSaveFailed => 'No se pudo añadir a la cronología';

  @override
  String get timelineImageFailed =>
      'Entrada guardada, pero no se pudo subir la foto';

  @override
  String get timelineDeleteConfirm =>
      '¿Eliminar esta entrada de la cronología?';

  @override
  String get timelineEditNote => 'Editar nota';

  @override
  String get timelineUnknownRecipe => 'Receta no encontrada';

  @override
  String get cookingDonePhotoHint =>
      'Foto para la cronología de Mealie (opcional)';

  @override
  String get assetsTitle => 'Adjuntos';

  @override
  String get assetsAdd => 'Añadir adjunto';

  @override
  String get assetsChooseFile => 'Archivo';

  @override
  String get assetsUploading => 'Subiendo…';

  @override
  String get assetsUploadFailed => 'No se pudo subir el adjunto';

  @override
  String assetsDeleteConfirm(String name) {
    return '¿Quitar «$name» de los adjuntos?';
  }

  @override
  String get assetsOpenFailed => 'No se pudo abrir el adjunto';

  @override
  String get assetsUnsupported =>
      'Mealie solo admite PDF, imágenes, TXT, MD, CSV y JSON.';

  @override
  String get assetsShare => 'Compartir';

  @override
  String get mealRulesTitle => 'Reglas de Mealie';

  @override
  String get mealRulesHint =>
      'También se usan en la web de Mealie. Si varias reglas se aplican al día y la comida, deben cumplirse todas. Si no se aplica ninguna, el dado elige entre todas las recetas.';

  @override
  String get mealRuleAdd => 'Añadir regla';

  @override
  String get mealRuleNewTitle => 'Nueva regla';

  @override
  String get mealRuleEditTitle => 'Editar regla';

  @override
  String get mealRuleDay => 'Día';

  @override
  String get mealRuleAnyDay => 'Cualquier día';

  @override
  String get mealRuleMealType => 'Comida';

  @override
  String get mealRuleAnyMeal => 'Cualquier comida';

  @override
  String get mealRuleConditionsTitle => 'Condiciones';

  @override
  String get mealRuleAllRecipes => 'Todas las recetas';

  @override
  String get mealRuleDeleteConfirm => '¿Eliminar esta regla?';

  @override
  String get mealRulesOffline =>
      'Las reglas de Mealie no están disponibles ahora; el dado usa la selección de la app.';

  @override
  String get mealRulesNoMatches =>
      'Ninguna receta cumple las reglas de Mealie para esta comida.';

  @override
  String get mealTypeSide => 'Segundo plato';

  @override
  String get mealTypeSnack => 'Snack';

  @override
  String get mealTypeDrink => 'Bebida';

  @override
  String get mealTypeDessert => 'Postre';

  @override
  String get foodsTitle => 'Alimentos';

  @override
  String get foodsOtherSection => 'Otros alimentos';

  @override
  String get unitsTitle => 'Unidades';

  @override
  String get newFood => 'Nuevo alimento';

  @override
  String get newUnit => 'Nueva unidad';

  @override
  String get editFood => 'Editar alimento';

  @override
  String get editUnit => 'Editar unidad';

  @override
  String get pluralNameLabel => 'Nombre en plural';

  @override
  String get abbreviationLabel => 'Abreviatura';

  @override
  String get pluralAbbreviationLabel => 'Abreviatura en plural';

  @override
  String get mergeAction => 'Combinar';

  @override
  String mergeIntoTitle(String name) {
    return 'Combinar «$name» con…';
  }

  @override
  String mergeConfirm(String from, String to) {
    return '«$from» se combinará con «$to»: todas las recetas y listas de la compra usarán después «$to» y «$from» se eliminará.';
  }

  @override
  String get mergeFailed => 'No se pudo combinar';

  @override
  String foodUnitDeleteConfirm(String name) {
    return '¿Eliminar «$name»? Los ingredientes que lo usan perderán la referencia.';
  }

  @override
  String get foodsUnitsEmpty => 'Todavía no hay entradas.';

  @override
  String mealRuleConditionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count condiciones',
      one: '1 condición',
    );
    return '$_temp0';
  }

  @override
  String get showAll => 'Mostrar todo';

  @override
  String get mealDiceModeTitle => 'El dado usa';

  @override
  String get mealDiceModeApp => 'Selección de la app';

  @override
  String get switchListTitle => 'Cambiar de lista';

  @override
  String get newShoppingList => 'Nueva lista de la compra';

  @override
  String shoppingListDeleteConfirm(String name) {
    return '¿Eliminar «$name»? También se eliminarán todos sus artículos.';
  }

  @override
  String get labelOrderTitle => 'Ordenar secciones';

  @override
  String get labelOrderHint =>
      'Arrastra para ordenar. Se aplica a esta lista, también en la web de Mealie.';

  @override
  String get labelOrderEmpty => 'Esta lista todavía no tiene secciones.';

  @override
  String get useAsActiveList => 'Usar como lista activa';

  @override
  String get activeListBadge => 'Activa';

  @override
  String get foodLabelLabel => 'Sección';

  @override
  String get foodNoLabel => 'Sin sección';

  @override
  String get aliasesLabel => 'Alias';

  @override
  String get aliasAddHint => 'Añadir alias';

  @override
  String get foodOnHand => 'Disponible en el hogar';

  @override
  String get timelineChildRecipesTitle =>
      'Añadir también a las recetas vinculadas';

  @override
  String timelineMadeForRecipe(String recipe) {
    return 'Hecho para $recipe';
  }

  @override
  String get timelineFilter => 'Filtrar entradas';

  @override
  String get timelineTypeComment => 'Cocinado y notas';

  @override
  String get timelineTypeInfo => 'Información';

  @override
  String get timelineTypeSystem => 'Sistema';

  @override
  String get listManagementTitle => 'Listas de la compra';

  @override
  String get managementTitle => 'Más';

  @override
  String get pinToHome => 'Añadir a la pantalla de inicio';

  @override
  String get unpinFromHome => 'Quitar de la pantalla de inicio';

  @override
  String homeScreenFull(int count) {
    return 'La pantalla de inicio está llena: máximo $count mosaicos. Quita primero otro en «Más».';
  }

  @override
  String get selectAction => 'Seleccionar';

  @override
  String selectedCount(int count) {
    return '$count seleccionados';
  }

  @override
  String get assignLabelAction => 'Asignar sección';

  @override
  String get assignLabelOverwriteHint =>
      'Sobrescribe la sección de todos los alimentos seleccionados.';

  @override
  String deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count entradas?',
      one: '¿Eliminar 1 entrada?',
    );
    return '$_temp0';
  }

  @override
  String get seedDataAction => 'Cargar datos predeterminados';

  @override
  String get seedFoodsHint =>
      'Crea los alimentos predeterminados de Mealie en el idioma elegido.';

  @override
  String get seedUnitsHint =>
      'Crea las unidades predeterminadas de Mealie en el idioma elegido.';

  @override
  String get seedLanguageLabel => 'Idioma';

  @override
  String get seedDuplicateWarning =>
      'Ya tienes entradas. Mealie no resuelve duplicados; tendrás que combinarlos tú después.';

  @override
  String get seedDone => 'Datos predeterminados creados';

  @override
  String get seedFailed => 'No se pudieron cargar los datos predeterminados';

  @override
  String get exportAction => 'Exportar';

  @override
  String get substitutionsLabel => 'Sustitutos';

  @override
  String get substitutionAddHint => 'Añadir sustituto';

  @override
  String get substitutionFoodLabel => 'Alimento (opcional)';

  @override
  String get substitutionNoteLabel => 'Nota (opcional)';

  @override
  String get substitutionNeedOne => 'Indica un alimento o una nota';

  @override
  String get useAbbreviationLabel => 'Usar abreviatura';

  @override
  String get useAbbreviationHint =>
      'Mostrar «g» en lugar de «gramo» en las recetas';

  @override
  String get fractionLabel => 'Mostrar como fracción';

  @override
  String get fractionHint => '½ en lugar de 0,5';

  @override
  String get standardizationTitle => 'Estandarización';

  @override
  String get standardizationHint =>
      'Para conversiones: 1 de esta unidad equivale a… (p. ej., 1 cda = 15 mililitros).';

  @override
  String get standardQuantityLabel => 'Cantidad estándar';

  @override
  String get standardUnitLabel => 'Unidad estándar';

  @override
  String get standardUnitNone => 'Ninguna';

  @override
  String get stdFluidOunce => 'Onza líquida (fl oz)';

  @override
  String get stdCup => 'Taza (EE. UU.)';

  @override
  String get stdOunce => 'Onza (oz)';

  @override
  String get stdPound => 'Libra (lb)';

  @override
  String get stdMilliliter => 'Mililitro';

  @override
  String get stdLiter => 'Litro';

  @override
  String get stdGram => 'Gramo';

  @override
  String get stdKilogram => 'Kilogramo';

  @override
  String get labelsTitle => 'Secciones';

  @override
  String get newLabel => 'Nueva sección';

  @override
  String get editLabel => 'Editar sección';

  @override
  String get colorLabel => 'Color';

  @override
  String labelDeleteConfirm(String name) {
    return '¿Eliminar «$name»? Los artículos y alimentos perderán esta sección.';
  }

  @override
  String get importMenuAction => 'Importar';

  @override
  String get archivedEmpty =>
      'Todavía no hay compras archivadas. Toca «Completar Compra» después de comprar: los artículos marcados se guardarán aquí.';

  @override
  String get sectionTitleLabel => 'Título de la sección';

  @override
  String get clearSection => 'Quitar sección';

  @override
  String get noPermissionGeneric =>
      'No tienes permiso para esto en Mealie. Pregunta a un administrador o gestor del hogar.';

  @override
  String get noPermissionEditRecipe =>
      'No puedes editar esta receta: está bloqueada o pertenece a otro hogar. Solo su creador o un administrador pueden hacerlo.';

  @override
  String get noPermissionDeleteRecipe =>
      'Solo el creador de la receta o un administrador pueden eliminarla.';

  @override
  String get noPermissionDemoteSelf =>
      'No puedes quitarte tus propios permisos de administrador.';

  @override
  String get recipeLockedHint => 'Bloqueada: solo su creador puede editarla';

  @override
  String get recipeDeleteOwnerOnlyHint =>
      'Solo su creador o un administrador pueden eliminarla';

  @override
  String get organizeReadOnlyHint =>
      'Solo lectura: crear, cambiar y eliminar requiere el permiso «El usuario puede administrar comidas, etiquetas y categorías».';

  @override
  String get notesNotSavedNoPermission =>
      'Nota no guardada: no tienes permiso para editar esta receta.';

  @override
  String get userManagementTitle => 'Gestión de Usuarios';

  @override
  String get editUserTitle => 'Editar Usuario';

  @override
  String get fullNameLabel => 'Nombre completo';

  @override
  String get usernameLabel => 'Usuario';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get householdLabel => 'Casa';

  @override
  String get permissionsTitle => 'Permisos';

  @override
  String get administratorLabel => 'Administrador';

  @override
  String get permCanInvite => 'El usuario puede invitar a otros al grupo';

  @override
  String get permCanManage =>
      'El usuario puede administrar la configuración del grupo';

  @override
  String get permCanManageHousehold => 'El usuario puede administrar el hogar';

  @override
  String get permCanOrganize =>
      'El usuario puede administrar comidas, etiquetas y categorías';

  @override
  String get advancedFeaturesLabel => 'Habilitar Características Avanzadas';

  @override
  String get passwordResetLinkAction =>
      'Generar enlace para restablecer contraseña';

  @override
  String get resetLockedUsersAction => 'Restablecer usuarios bloqueados';

  @override
  String get inviteLinkTitle => 'Link de invitación';

  @override
  String get inviteAction => 'Invitar';

  @override
  String get userUpdated => 'Usuario actualizado';

  @override
  String get createUserTitle => 'Crear usuario';

  @override
  String get userCreated => 'Usuario creado';

  @override
  String userDeleteConfirm(String name) {
    return '¿Eliminar «$name»? La cuenta se eliminará de Mealie.';
  }

  @override
  String get passwordResetLinkCopied =>
      'Enlace copiado: pásaselo al usuario. Solo es válido por tiempo limitado.';

  @override
  String lockedUsersReset(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usuarios desbloqueados',
      one: '1 usuario desbloqueado',
      zero: 'No hay usuarios bloqueados',
    );
    return '$_temp0';
  }

  @override
  String get inviteUsesLabel => 'Número de usos';

  @override
  String get inviteCreated => 'Enlace de invitación creado';

  @override
  String get inviteEmailHint =>
      'Correo electrónico (opcional: Mealie enviará la invitación)';

  @override
  String get inviteEmailSent => 'Invitación enviada por correo';

  @override
  String get inviteEmailFailed =>
      'No se pudo enviar el correo (¿está configurado SMTP en Mealie?). El enlace sigue funcionando.';

  @override
  String get copyLinkAction => 'Copiar enlace';

  @override
  String get youLabel => 'Tú';

  @override
  String get membersPermissionsHint =>
      'Puedes cambiar los permisos de los miembros de tu hogar, pero no los tuyos.';

  @override
  String get householdManagementTitle => 'Gestión de la Casa';

  @override
  String get householdsTitle => 'Casas';

  @override
  String get createHouseholdTitle => 'Crear Casa';

  @override
  String get householdNameLabel => 'Nombre de la Casa';

  @override
  String get householdPreferencesTitle => 'Preferencias de la Casa';

  @override
  String get privateHouseholdLabel => 'Casa Privada';

  @override
  String get privateHouseholdHint =>
      'Establecer tu hogar como privado, desactivará todas las opciones de vista pública. Esto sobreescribe cualquier configuración individual de vista pública';

  @override
  String get lockRecipeEditsLabel =>
      'Bloquear la edición de receta de otros hogares';

  @override
  String get lockRecipeEditsHint =>
      'Cuando está habilitado, sólo los usuarios de tu hogar pueden editar las recetas creadas por tu hogar';

  @override
  String get householdRecipePreferencesTitle =>
      'Preferencias de la Receta de la Casa';

  @override
  String get groupsTitle => 'Grupos';

  @override
  String get groupLabel => 'Grupo';

  @override
  String get createGroupTitle => 'Crear Grupo';

  @override
  String get groupNameLabel => 'Nombre del Grupo';

  @override
  String get groupPreferencesTitle => 'Preferencias de grupo';

  @override
  String get privateGroupLabel => 'Grupo privado';

  @override
  String get privateGroupHint =>
      'Establecer tu grupo como privado, desactivará todas las opciones de vista pública. Esto sobreescribe cualquier configuración individual de vista pública';

  @override
  String get firstDayOfWeekLabel => 'Primer día de la semana';

  @override
  String get showAnnouncementsLabel => 'Mostrar anuncios de Mealie';

  @override
  String get recipePublicDefaultLabel =>
      'Permite a los usuarios fuera de tu grupo ver tus recetas';

  @override
  String get recipeShowNutritionDefaultLabel =>
      'Mostrar la información nutricional';

  @override
  String get recipeShowAssetsDefaultLabel => 'Mostrar recursos de las recetas';

  @override
  String get recipeLandscapeDefaultLabel => 'Vista apaisada por defecto';

  @override
  String get recipeDisableCommentsDefaultLabel =>
      'Desactivar los comentarios de los usuarios';

  @override
  String get myHouseholdSection => 'Mi casa';

  @override
  String get myGroupSection => 'Mi grupo';

  @override
  String get preferencesSaved => 'Configuración guardada';

  @override
  String get cannotDeleteWithUsers =>
      'Todavía tiene usuarios: muévelos o elimínalos primero en Gestión de usuarios.';

  @override
  String deleteHouseholdConfirm(String name) {
    return '¿Eliminar la casa «$name»?';
  }

  @override
  String deleteGroupConfirm(String name) {
    return '¿Eliminar el grupo «$name»?';
  }

  @override
  String usersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usuarios',
      one: '1 usuario',
      zero: 'Sin usuarios',
    );
    return '$_temp0';
  }

  @override
  String get originalUrlLabel => 'URL original';

  @override
  String get copyTextAction => 'Copiar texto';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get changelogEnglishHint =>
      'Las novedades solo están en inglés: con «Copiar texto» puedes pegarlas, por ejemplo, en un traductor.';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get favoritesEmpty =>
      'Aún no hay favoritos. Toca el corazón en una receta para guardarla aquí.';

  @override
  String get changelogTitle => 'Changelog';

  @override
  String get changeProfileImage => 'Cambiar foto de perfil';

  @override
  String get profileImageUpdated => 'Foto de perfil actualizada';

  @override
  String get profileImageFailed => 'No se pudo subir la foto de perfil';

  @override
  String get myAccountTitle => 'Mi cuenta';

  @override
  String get ownAccountHint =>
      'Aquí puedes editar tu propia cuenta. Los demás usuarios los gestionan los administradores y los miembros con el permiso «gestionar».';

  @override
  String get changePasswordAction => 'Cambiar contraseña';

  @override
  String get currentPasswordLabel => 'Contraseña actual';

  @override
  String get newPasswordLabel => 'Nueva contraseña';

  @override
  String get confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get passwordTooShort => 'Al menos 8 caracteres';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get passwordUpdated => 'Contraseña actualizada';

  @override
  String get passwordChangeFailed => 'No se pudo cambiar la contraseña';

  @override
  String passwordManagedExternally(String method) {
    return 'Inicias sesión mediante $method: cambia tu contraseña allí.';
  }

  @override
  String get bulkAddHint => 'Una línea por entrada.';

  @override
  String bulkAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count entradas',
      one: 'Añadir 1 entrada',
    );
    return '$_temp0';
  }

  @override
  String get linkRecipeAction => 'Vincular receta';

  @override
  String get useFoodAction => 'Usar alimento en lugar de receta';

  @override
  String get addSubstitutionsAction => 'Añadir sustituciones';

  @override
  String get clearSubstitutionsAction => 'Quitar sustituciones';

  @override
  String get recipeSubstitutionsTitle => 'Sustituciones';

  @override
  String get substitutionUnknownFood =>
      'Solo alimentos existentes; si no, usa la nota';

  @override
  String get insertAboveAction => 'Insertar arriba';

  @override
  String get insertBelowAction => 'Insertar debajo';

  @override
  String get moveToTopAction => 'Mover al inicio';

  @override
  String get moveToBottomAction => 'Mover al fondo';

  @override
  String get linkReferencesAction => 'Vincular referencias';

  @override
  String get editMarkdownAction => 'Editar Markdown';

  @override
  String get previewMarkdownAction => 'Vista previa Markdown';

  @override
  String get insertStepImageAction => 'Subir imagen';

  @override
  String get mergeAboveAction => 'Combinar por encima';

  @override
  String get linkedToOtherStep => 'Enlazado a otro paso';

  @override
  String get noNotesToLink => 'No hay notas para vincular';

  @override
  String get ownerLabel => 'Propietario';

  @override
  String get ingredientParserTitle => 'Analizador de ingredientes';

  @override
  String ingredientParserHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ingredientes aún no están estructurados. Elige un analizador, revisa el resultado y aplícalo.',
      one:
          '1 ingrediente aún no está estructurado. Elige un analizador, revisa el resultado y aplícalo.',
    );
    return '$_temp0';
  }

  @override
  String get parserNlp => 'Procesador de lenguaje natural';

  @override
  String get parserBrute => 'Analizador bruto';

  @override
  String get parserOpenai => 'Analizador OpenAI';

  @override
  String get parserApp => 'Sin conexión (app)';

  @override
  String get parseFailed => 'Error al analizar';

  @override
  String get parseAction => 'Analizar';

  @override
  String applyParsedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aplicar $count ingredientes',
      one: 'Aplicar 1 ingrediente',
      zero: 'Nada seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get parsedNewBadge => 'nuevo';

  @override
  String get hoursShort => 'h';

  @override
  String get minutesShort => 'min';

  @override
  String get timeExtraHint => 'Extra, p. ej. «más toda la noche»';

  @override
  String get yieldLabel => 'Porciones';

  @override
  String get yieldTextLabel => 'Texto de porciones';

  @override
  String get prepTimeLabel => 'Tiempo de preparación';

  @override
  String get performTimeLabel => 'Tiempo de cocción';

  @override
  String get totalTimeLabel => 'Tiempo total';

  @override
  String get settingPublicRecipe => 'Receta pública';

  @override
  String get settingShowNutrition => 'Mostrar valores nutricionales';

  @override
  String get settingShowAssets => 'Mostrar recursos';

  @override
  String get settingLandscapeView => 'Vista apaisada';

  @override
  String get settingDisableComments => 'Desactivar comentarios';

  @override
  String get settingDisableAmount => 'Desactivar cantidades de ingredientes';

  @override
  String get settingLocked => 'Bloqueada';

  @override
  String get settingLockedOwnerOnly =>
      'Solo el creador puede bloquear o desbloquear la receta.';

  @override
  String get apiExtrasTitle => 'API Extras';

  @override
  String get apiExtrasHint =>
      'Pares clave/valor personalizados para aplicaciones de terceros, p. ej. para activar automatizaciones.';

  @override
  String get extraKeyLabel => 'Clave';

  @override
  String get extraValueLabel => 'Valor';

  @override
  String get addExtraAction => 'Añadir extra';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get discardChangesConfirm => '¿Descartar los cambios no guardados?';

  @override
  String get discardChanges => 'Descartar cambios';

  @override
  String get imageFromUrl => 'Imagen desde URL';

  @override
  String get deleteRecipeImage => 'Borrar la imagen de la receta';

  @override
  String get deleteRecipeImageConfirm =>
      '¿Estás seguro de que quieres borrar esta imagen de la receta?';

  @override
  String get bulkAddIngredients => 'Añadir ingredientes en masa';

  @override
  String get bulkAddSteps => 'Añadir pasos en masa';

  @override
  String get stepImageFailed => 'No se pudo subir la imagen';

  @override
  String get servingsAndTimes => 'Porciones y tiempos';

  @override
  String get recipeSettingsTitle => 'Ajustes de la receta';

  @override
  String get jsonEditorTitle => 'Editor de JSON';

  @override
  String get jsonInvalid => 'JSON no válido: revísalo.';

  @override
  String get editorOfflineHint =>
      'Abierto sin conexión: para guardar se necesita conexión. Los campos nuevos de Mealie (p. ej. sustituciones) se conservan sin cambios.';

  @override
  String get parseLineFailed => 'No reconocido: se mantiene sin cambios';

  @override
  String get createManualTitle => 'Crear receta manualmente';

  @override
  String get createManualHint =>
      'Introduce un nombre: después añade ingredientes, pasos, imagen y todo lo demás en el editor de recetas.';

  @override
  String get createManualButton => 'Crear y editar';

  @override
  String get changelogEmpty => 'Todavía no hay entradas para esta versión.';

  @override
  String get finderDescription =>
      'Busca recetas basadas en los ingredientes que tengas disponibles. También puede filtrar por utensilios disponibles, y establecer un número máximo de ingredientes o herramientas que faltan.';

  @override
  String get finderSelectedIngredients => 'Ingredientes seleccionados';

  @override
  String get finderNoIngredientsSelected => 'Ningún ingrediente seleccionado';

  @override
  String get finderMissing => 'Faltan';

  @override
  String get finderNoRecipesFound => 'No se encontraron recetas';

  @override
  String get finderNoRecipesFoundDescription =>
      'Intenta añadir más ingredientes a tu búsqueda o ajustar tus filtros';

  @override
  String get finderIncludeFoodsOnHand => 'Incluye ingredientes a mano';

  @override
  String get finderIncludeToolsOnHand => 'Incluye utensilios disponibles';

  @override
  String get finderIncludeSubstitutions => 'Incluir sustitutos';

  @override
  String get finderSubstituting => 'Sustituyendo';

  @override
  String finderSubstituteForFood(String substitute, String food) {
    return '$substitute en lugar de $food';
  }

  @override
  String get finderMaxMissingIngredients => 'Máximo de ingredientes que faltan';

  @override
  String get finderMaxMissingTools => 'Máximo de utensilios que faltan';

  @override
  String get finderSelectedTools => 'Utensilios seleccionados';

  @override
  String get finderReadyToMake => 'Listo para hacer';

  @override
  String get finderAlmostReadyToMake => 'Casi listo para hacer';

  @override
  String get finderSettings => 'Ajustes';

  @override
  String get finderLoadingRecipes => 'Cargando recetas';

  @override
  String get finderClearSelection => 'Borrar selección';

  @override
  String get finderOfflineHint =>
      'Sin conexión con el servidor: los resultados proceden de las recetas guardadas en este dispositivo.';

  @override
  String get sendPeerOfflineHint =>
      'No disponible ahora – llegará cuando se abra la app en ese dispositivo';

  @override
  String sendDeliveredLater(String device) {
    return '«$device» no está disponible ahora. La receta llegará en cuanto se abra la app en ese dispositivo.';
  }

  @override
  String get sendQueuedOffline =>
      'Sin conexión ahora. La receta se enviará automáticamente cuando vuelvas a estar en línea.';

  @override
  String get searchHasAll => 'Tiene todo';

  @override
  String get searchHasAny => 'Tiene alguna';

  @override
  String get recipeFilterTitle => 'Filtro';

  @override
  String get finderOtherFilters => 'Otros filtros';

  @override
  String get qfOpEquals => 'es igual a';

  @override
  String get qfOpNotEquals => 'no se corresponde';

  @override
  String get qfOpGreater => 'es mayor que';

  @override
  String get qfOpGreaterEq => 'es mayor que o igual a';

  @override
  String get qfOpLess => 'es menor que';

  @override
  String get qfOpLessEq => 'es menor que o igual a';

  @override
  String get qfOpNewerThan => 'es más reciente que';

  @override
  String get qfOpOlderThan => 'es anterior a';

  @override
  String qfDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count días',
      one: 'hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get filterResetAll => 'Restablecer todos los filtros';

  @override
  String get filterAny => 'Todos';

  @override
  String get filterOfflineIgnored =>
      'Sin conexión, los «Otros filtros» solo se aplican en su forma sencilla.';

  @override
  String linkedRecipesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas vinculadas',
      one: 'Una receta vinculada',
      zero: 'No hay recetas vinculadas',
    );
    return '$_temp0';
  }

  @override
  String get shoppingReminderNotificationsOff =>
      'Las notificaciones de Mealie Recipes están desactivadas; sin ellas no puede aparecer el recordatorio de compra. Actívalas en los ajustes.';

  @override
  String get shoppingReminderInactiveHint =>
      'El recordatorio de compra no puede funcionar ahora: permite el acceso a la ubicación «Siempre» y las notificaciones.';

  @override
  String get bulkImportTitle => 'Importación masiva desde URL';

  @override
  String get bulkImportDescription =>
      'El importador masivo de recetas te permite importar múltiples recetas a la vez poniendo en cola los sitios en el backend y ejecutando la tarea en segundo plano. Esto puede ser útil al migrar inicialmente a Mealie, o cuando desea importar un gran número de recetas.';

  @override
  String get bulkAddTitle => 'Añadir en masa';

  @override
  String get bulkImportSetOrganizers => 'Establecer categorías y etiquetas';

  @override
  String get bulkImportStarted =>
      'El proceso de importación masiva se ha iniciado';

  @override
  String get bulkImportFailed => 'El proceso de importación masiva ha fallado';

  @override
  String get bulkImportReports => 'Importación masiva';

  @override
  String get bulkImportUrlHint => 'URL de la receta';

  @override
  String get migrationsTitle => 'Migración de datos';

  @override
  String get migrationsDescription =>
      'Las recetas pueden migrarse desde otra aplicación soportada a Mealie. Esta es una excelente manera de empezar con Mealie. Mover datos entre las instancias de Mealie, o restaurar una copia de seguridad de Mealie anterior, se hace con las herramientas de copia de seguridad y restauración.';

  @override
  String get migrationNew => 'Nueva Migración';

  @override
  String get migrationChooseType => 'Elegir tipo de migración';

  @override
  String get noFileSelected => 'Ningún Archivo Seleccionado';

  @override
  String migrationTagAll(String tag) {
    return 'Etiqueta todas las recetas con la etiqueta $tag';
  }

  @override
  String get migrationPrevious => 'Migraciones Anteriores';

  @override
  String get migrationMealieDescription =>
      'Mealie puede importar recetas de la aplicación Mealie desde una versión pre v1.0. Exporta tus recetas de tu antigua instancia y sube el archivo zip a continuación. Tenga en cuenta que sólo se pueden importar recetas de la exportación. Esto sólo se aplica a instancias anteriores a v1. . Una copia de seguridad tomada de la v1.0 o posterior debería ser restaurada con las herramientas de copia de seguridad y restauración.';

  @override
  String get migrationChowdownDescription =>
      'Mealie soporta nativamente el formato de repositorio chowdown. Descarga el código del repositorio como un archivo .zip y súbelo abajo.';

  @override
  String get migrationCopyMeThatDescription =>
      'Mealie puede importar recetas desde Copie Me That. Exporta tus recetas en formato HTML, luego sube el archivo .zip.';

  @override
  String get migrationMyRecipeBoxDescription =>
      'Mealie puede importar recetas de My Recipe Box. Exporta tus recetas en formato CSV y sube el archivo a continuación.';

  @override
  String get migrationNextcloudDescription =>
      'Las recetas Nextcloud se pueden importar desde un archivo zip que contiene los datos almacenados en Nextcloud. Consulte la estructura de carpetas de ejemplo a continuación para asegurarse de que sus recetas pueden ser importadas.';

  @override
  String get migrationPaprikaDescription =>
      'Mealie puede importar recetas de la aplicación Paprika. Exporta tus recetas de paprika, renombra la extensión del fichero a .zip y súbala a continuación.';

  @override
  String get migrationPlanToEatDescription =>
      'Mealie puede importar recetas de Plan to Eat.';

  @override
  String get migrationRecipeKeeperDescription =>
      'Mealie puede importar recetas de Recipe Keeper. Exporta tus recetas en formato zip y luego sube el archivo a continuación.';

  @override
  String get migrationTandoorDescription =>
      'Mealie puede importar recetas de Tandoor. Exporta tus datos en el formato \"Por defecto\" y luego sube el archivo .zip.';

  @override
  String get migrationCooknDescription =>
      'Mealie no puede importar recetas de DVO Cook\'n X3. Exporta un recetario o un menú en el formato \"Cook\'n\", renómbralo a la extensión .zip y sube el .zip en la sección de abajo.';

  @override
  String get reportTitle => 'Informe';

  @override
  String get recipeDataTitle => 'Datos de la receta';

  @override
  String get recipeDataDescription =>
      'Utiliza esta sección para gestionar los datos asociados a tus recetas. Puedes realizar varias acciones de forma masiva en tus recetas, como exportar, eliminar, etiquetar y asignar categorías.';

  @override
  String get recipeDataTagTitle => 'Etiquetar Recetas';

  @override
  String get recipeDataCategorizeTitle => 'Categorizar recetas';

  @override
  String get recipeDataSettingsTitle => 'Actualizar configuración';

  @override
  String get recipeDataExportTitle => 'Exportar recetas';

  @override
  String get recipeDataDeleteTitle => 'Borrar Recetas';

  @override
  String recipeDataExportConfirm(int count) {
    return 'Las siguientes recetas ($count) serán exportadas.';
  }

  @override
  String get recipeDataExportsTitle => 'Exportación de datos';

  @override
  String get recipeDataExportsDescription =>
      'Esta sección proporciona enlaces a las exportaciones disponibles listas para descargar. Estas exportaciones caducan, así que asegúrate de descargarlas mientras estén disponibles.';

  @override
  String get recipeDataPurgeExports => 'Limpiar exportaciones';

  @override
  String get recipeDataPurgeConfirm =>
      '¿Está seguro de que desea eliminar todos sus datos de exportación?';

  @override
  String get recipeActionsTitle => 'Acciones de Receta';

  @override
  String get recipeActionNew => 'Nueva Acción de Receta';

  @override
  String get recipeActionEdit => 'Editar Acción de Receta';

  @override
  String get recipeActionTypeLink => 'Enlace';

  @override
  String get recipeActionTypePost => 'Publicar';

  @override
  String get webhooksTitle => 'Webhooks';

  @override
  String get webhooksDescription =>
      'Los webhooks definidos a continuación se ejecutarán cuando una comida esté definida para el día. A la hora prevista se enviarán los webhooks con los datos de la receta programada para el día. Tenga en cuenta que la ejecución de webhook no es exacta. Los webhooks se ejecutan en un intervalo de 5 minutos, por lo que los webhooks se ejecutarán en 5 minutos +/- de los programados.';

  @override
  String get webhookName => 'Nombre del Webhook';

  @override
  String get webhookUrl => 'Dirección URL del Webhook';

  @override
  String get notifiersTitle => 'Notificaciones';

  @override
  String get notifiersDescription =>
      'Setup email and push notifications that trigger on specific events.';

  @override
  String get notifierNew => 'Nueva notificación';

  @override
  String get notifierDescription =>
      'Mealie utiliza la biblioteca Apprise para generar notificaciones. Ofrecen muchas opciones para que los servicios se usen para notificaciones. Consulte su wiki para obtener una guía completa sobre cómo crear la URL para su servicio. Si está disponible, seleccionar el tipo de notificación puede incluir características extra.';

  @override
  String get notifierAppriseUrl => 'URL de aviso';

  @override
  String get notifierAppriseUrlSkipped =>
      'URL de Apprise (omitida si está en blanco)';

  @override
  String get notifierAppriseUrlBlankHint =>
      'Dado que las URL de Apprise suelen contener información confidencial, este campo se deja en blanco intencionalmente durante la edición. Si desea actualizar la URL introdúzcala aquí, de lo contrario, déjelo en blanco para conservar la URL actual.\n';

  @override
  String get notifierEnable => 'Habilitar notificador';

  @override
  String get notifierWhatEvents =>
      '¿A qué eventos debe suscribirse este notificador?';

  @override
  String get notifierRecipeEvents => 'Eventos de receta';

  @override
  String get notifierUserEvents => 'Eventos de los usuarios';

  @override
  String get notifierMealplanEvents => 'Eventos del plan de comidas';

  @override
  String get notifierShoppingListEvents => 'Eventos de lista de la compra';

  @override
  String get notifierCookbookEvents => 'Eventos del recetario';

  @override
  String get notifierTagEvents => 'Eventos de etiqueta';

  @override
  String get notifierCategoryEvents => 'Eventos de Categoría';

  @override
  String get notifierLabelEvents => 'Eventos de etiqueta';

  @override
  String get notifierUserSignup => 'Cuando un nuevo usuario se une a tu grupo';

  @override
  String get notifierCreate => 'Crear';

  @override
  String get notifierUpdate => 'Actualizar';

  @override
  String get notifierDelete => 'Eliminar';

  @override
  String get notifierTestSent => 'Mensaje enviado';

  @override
  String get adminTitle => 'Opciones del adminstrador';

  @override
  String get backupsTitle => 'Copias de Seguridad';

  @override
  String get backupsDescription =>
      'Las copias de seguridad son guardados completos de las carpetas database y data del sitio. Esto incluye todo y no puede ser configurado para excluir subconjuntos de datos. Puedes pensar en ello como una \'instantánea\' de Mealie en un momento en específico. Estas sirven para exportar e importar datos, o clonar el sitio a otra ubicación de manera intercompatible.';

  @override
  String get backupCreateHeading => 'Crear una copia de seguridad';

  @override
  String get backupCreated => 'Copia de seguridad creada con éxito';

  @override
  String get backupCreateFailed =>
      'Error al crear la copia de seguridad. Ver archivo de registro';

  @override
  String get backupDelete => 'Eliminar copia de seguridad';

  @override
  String get backupDeleted => 'Copia de seguridad eliminada';

  @override
  String get backupRestore => 'Restaurar copia de seguridad';

  @override
  String get backupRestoreDescription =>
      'Restaurar esta copia de seguridad sobrescribirá todos los datos actuales de su base de datos y del directorio de datos y los sustituirá por el contenido de esta copia. Si la restauración se realiza correctamente, se cerrará su sesión.';

  @override
  String get backupCannotBeUndone =>
      'Esta acción no se puede deshacer, use con precaución.';

  @override
  String get backupAcknowledge =>
      'Entiendo que esta acción es irreversible, destructiva y puede causar pérdida de datos';

  @override
  String get backupRestoreSuccess => 'Restauración exitosa';

  @override
  String get backupRestoreFailed =>
      'Restauración fallida. Compruebe los registros de su servidor para más detalles';

  @override
  String get maintenanceTitle => 'Mantenimiento';

  @override
  String get maintenanceSummary => 'Índice';

  @override
  String get maintenanceStorage => 'Detalle del almacenamiento';

  @override
  String get maintenanceDataDirSize => 'Tamaño del Directorio de Datos';

  @override
  String get maintenanceCleanableDirs => 'Directorios Eliminables';

  @override
  String get maintenanceCleanableImages => 'Imágenes Eliminables';

  @override
  String get maintenanceTempDir => 'Directorio temporal (.temp)';

  @override
  String get maintenanceBackupsDir =>
      'Directorio de Copias de Seguridad (respaldos)';

  @override
  String get maintenanceGroupsDir => 'Directorio de Grupos (grupos)';

  @override
  String get maintenanceRecipesDir => 'Directorio de Recetas (recetas)';

  @override
  String get maintenanceUserDir => 'Directorio de usuario (usuario)';

  @override
  String get maintenanceCleanDirs => 'Limpiar directorios';

  @override
  String get maintenanceCleanDirsDescription =>
      'Remueve todas las carpetas de receta sin UUID válido';

  @override
  String get maintenanceCleanTemp => 'Eliminar archivos temporales';

  @override
  String get maintenanceCleanTempDescription =>
      'Eliminar todos los archivos y carpetas del directorio .temp';

  @override
  String get maintenanceCleanImages => 'Limpiar imágenes';

  @override
  String get maintenanceCleanImagesDescription =>
      'Elimina todas las imágenes que no terminan con .webp';

  @override
  String get maintenanceActions => 'Acciones';

  @override
  String get adminConfiguration => 'Configuración';

  @override
  String get adminAppVersion => 'Versión de la aplicación';

  @override
  String get adminUpToDate => 'Mealie está actualizada';

  @override
  String adminVersionOutdated(String current, String latest) {
    return 'Su versión actual ($current) no coincide con la última versión. Considere actualizar a la última versión ($latest).';
  }

  @override
  String get adminBaseUrl => 'URL base del servidor';

  @override
  String get adminBaseUrlOk =>
      'La URL del servidor no coincide con la predeterminada';

  @override
  String get adminBaseUrlError =>
      '`BASE_URL` sigue siendo el valor por defecto en el servidor API. Esto causará problemas con las notificaciones generadas en el servidor de correos electrónicos, etc.';

  @override
  String adminAuthReady(String provider) {
    return '$provider listo';
  }

  @override
  String adminAuthNotReady(String provider) {
    return '$provider no está listo';
  }

  @override
  String adminAuthDisabled(String provider) {
    return '$provider desactivado';
  }

  @override
  String adminAuthSuccessText(String provider) {
    return 'Todas las variables necesarias de $provider están configuradas.';
  }

  @override
  String adminAuthErrorText(String provider) {
    return 'No todos los valores de $provider están configurados. Puedes ignorarlo si no usas la autenticación $provider.';
  }

  @override
  String adminAuthDisabledText(String envVar) {
    return 'Para activarlo, establece $envVar en true.';
  }

  @override
  String get adminEmailStatus =>
      'Estado de la Configuración del Correo Electrónico';

  @override
  String get adminEmailConfigured => 'Email configurado';

  @override
  String get adminNotReady => 'No Listo - Comprobar variables de ambiente';

  @override
  String get adminSucceeded => 'Logrado';

  @override
  String get adminFailed => 'Error';

  @override
  String get adminSiteStatistics => 'Estadísticas del Sitio';

  @override
  String get adminUncategorized => 'Recetas sin categorizar';

  @override
  String get adminUntagged => 'Recetas sin etiquetar';

  @override
  String get adminGeneralAbout => 'Información General';

  @override
  String get adminVersion => 'Versión';

  @override
  String get adminBuild => 'Compilación';

  @override
  String get adminApplicationMode => 'Modo de Aplicación';

  @override
  String get adminProduction => 'Producción';

  @override
  String get adminDevelopment => 'Desarrollo';

  @override
  String get adminDemoStatus => 'Modo Demo';

  @override
  String get adminDemo => 'Versión Demo';

  @override
  String get adminNotDemo => 'No Demo';

  @override
  String get adminApiPort => 'Puerto de API';

  @override
  String get adminApiDocs => 'Documentación de API';

  @override
  String get adminDatabaseType => 'Tipo de base de datos';

  @override
  String get adminDatabaseUrl => 'URL de base de datos';

  @override
  String get adminDefaultGroup => 'Grupo Predeterminado';

  @override
  String get adminDefaultHousehold => 'Casa predeterminada';

  @override
  String get adminScraperVersion => 'Versión de Analizador de Recetas';

  @override
  String get adminStatUsers => 'Usuarios';

  @override
  String get adminStatHouseholds => 'Casas';

  @override
  String get adminStatGroups => 'Grupos';

  @override
  String get recipeDuplicate => 'Duplicar receta';

  @override
  String get recipeDuplicateAction => 'Duplicar';

  @override
  String get recipeShareLink => 'Compartir receta';

  @override
  String get recipeShareExpiration => 'Fecha de vencimiento';

  @override
  String get recipeShareCopied => 'Enlace copiado al portapapeles';

  @override
  String get enabledLabel => 'Habilitado';

  @override
  String get disabledLabel => 'Deshabilitado';

  @override
  String get testAction => 'Prueba';

  @override
  String get yesLabel => 'Si';

  @override
  String get noLabel => 'No';

  @override
  String get downloadAction => 'Descargar';

  @override
  String get backupUpload => 'Subir';

  @override
  String get zipImportButton => 'Importar desde zip';

  @override
  String get zipImportDescription =>
      'Importa una receta única que fue exportada desde otra instancia de Mealie.';

  @override
  String get reportStatus => 'Estado';

  @override
  String get reportDate => 'Fecha';

  @override
  String get recipeActionTitleLabel => 'Título';

  @override
  String get clearAll => 'Eliminar';

  @override
  String get recipeDataSettingsExplanation =>
      'Los ajustes seleccionados aquí, excluyendo la opción bloqueada, se aplicarán a todas las recetas seleccionadas.';

  @override
  String get adminAllowSignup => 'Permitir registro';

  @override
  String get adminAllowPasswordLogin =>
      'Permitir inicio de sesión con contraseña';

  @override
  String get adminEmailInvalid => 'Introduce una dirección de correo válida.';

  @override
  String adminEmailTestResult(String result) {
    return 'Prueba de correo: $result';
  }

  @override
  String get adminSendTestEmail => 'Enviar correo de prueba';

  @override
  String get adminTestEmailAddress => 'Destinatario';

  @override
  String get backupCreate => 'Crear copia de seguridad';

  @override
  String backupDeleteConfirm(String name) {
    return '¿Eliminar la copia de seguridad «$name»?';
  }

  @override
  String get backupPostgresNote =>
      'Si usas PostgreSQL, revisa el proceso de copia/restauración en la documentación de Mealie antes de restaurar.';

  @override
  String get backupUploaded => 'Copia de seguridad subida';

  @override
  String get backupsEmpty => 'Aún no hay copias de seguridad.';

  @override
  String get bulkImportAddRow => 'Añadir URL';

  @override
  String get bulkImportStart => 'Iniciar importación';

  @override
  String get chooseFileButton => 'Elegir archivo';

  @override
  String get deselectAllAction => 'Deseleccionar todo';

  @override
  String get downloadFailed => 'Error en la descarga';

  @override
  String get fileSaved => 'Archivo guardado';

  @override
  String get loadFailed => 'No se pudo cargar';

  @override
  String get maintenanceActionsWarning =>
      'Las acciones de mantenimiento son destructivas y deben usarse con precaución. Cualquiera de ellas es irreversible.';

  @override
  String get maintenanceConfirm =>
      'Esta acción es destructiva y no se puede deshacer. ¿Continuar?';

  @override
  String get maintenanceDone => 'Hecho';

  @override
  String get maintenanceFailed => 'La acción de mantenimiento falló';

  @override
  String get maintenanceRun => 'Ejecutar';

  @override
  String get migrationFailed => 'La migración falló';

  @override
  String get migrationStart => 'Iniciar migración';

  @override
  String get migrationStarted =>
      'Migración terminada: consulta el informe abajo.';

  @override
  String get moreImportOptions => 'Más opciones de importación';

  @override
  String notifierDeleteConfirm(String name) {
    return '¿Eliminar la notificación «$name»?';
  }

  @override
  String get notifierEdit => 'Editar notificación';

  @override
  String notifierEventCount(int count) {
    return 'Eventos: $count';
  }

  @override
  String get notifierTestFailed => 'No se pudo enviar el mensaje de prueba';

  @override
  String get notifiersEmpty => 'Aún no hay notificaciones.';

  @override
  String recipeActionDeleteConfirm(String name) {
    return '¿Eliminar la acción de receta «$name»?';
  }

  @override
  String get recipeActionFailed => 'La acción de receta falló';

  @override
  String get recipeActionSent => 'Receta enviada';

  @override
  String get recipeActionUrlHint => 'Marcadores';

  @override
  String get recipeActionsDescription =>
      'Las acciones de receta aparecen en el menú de cada receta. «Enlace» abre la URL; «Publicar» hace que el servidor de Mealie envíe la receta a la URL.';

  @override
  String get recipeActionsEmpty => 'Aún no hay acciones de receta.';

  @override
  String recipeDataDeleteConfirm(int count) {
    return '¿Eliminar las recetas seleccionadas ($count)? No se puede deshacer.';
  }

  @override
  String recipeDataDeleteForbidden(int count) {
    return 'No puedes eliminar $count de las recetas seleccionadas (solo su creador o un administrador).';
  }

  @override
  String recipeDataDeleted(int count) {
    return 'Recetas eliminadas: $count';
  }

  @override
  String get recipeDataExportAction => 'Exportar';

  @override
  String get recipeDataExportDone =>
      'Exportación creada: descárgala en Exportaciones de datos.';

  @override
  String recipeDataExportExpires(String date) {
    return 'caduca $date';
  }

  @override
  String get recipeDataExportFailed => 'La exportación falló';

  @override
  String get recipeDataExportsEmpty => 'No hay exportaciones disponibles.';

  @override
  String recipeDataUpdated(int count) {
    return 'Recetas actualizadas: $count';
  }

  @override
  String get recipeDuplicated => 'Receta duplicada';

  @override
  String get recipeExportJson => 'Exportar como JSON';

  @override
  String get recipeExportZip => 'Exportar como ZIP (con imagen)';

  @override
  String get recipeShareCreate => 'Crear enlace';

  @override
  String get recipeShareDescription =>
      'Cualquiera con el enlace puede ver esta receta en el navegador, sin cuenta, hasta que caduque.';

  @override
  String get recipeShareEmpty => 'Aún no hay enlaces compartidos.';

  @override
  String recipeShareExpiresAt(String date) {
    return 'Caduca $date';
  }

  @override
  String get recipeWebToolsMenu => 'Duplicar, enlace para compartir y más';

  @override
  String get reload => 'Recargar';

  @override
  String get reportDeleteConfirm => '¿Eliminar este informe?';

  @override
  String get reportEntries => 'Entradas';

  @override
  String get reportFailedEntries => 'Fallidas';

  @override
  String get reportOnlyFailed => 'Mostrar solo las entradas fallidas';

  @override
  String get reportStatusFailure => 'Error';

  @override
  String get reportStatusInProgress => 'En curso';

  @override
  String get reportStatusPartial => 'Parcial';

  @override
  String get reportStatusSuccess => 'Correcto';

  @override
  String get reportsEmpty => 'Aún no hay informes.';

  @override
  String get uploadFailed => 'Error al subir';

  @override
  String webhookDeleteConfirm(String name) {
    return '¿Eliminar el webhook «$name»?';
  }

  @override
  String get webhookEdit => 'Editar webhook';

  @override
  String get webhookNew => 'Nuevo webhook';

  @override
  String get webhookTestFailed => 'No se pudo iniciar la prueba';

  @override
  String get webhookTestSent => 'Webhook de prueba enviado';

  @override
  String get webhookTime => 'Hora (local)';

  @override
  String get webhooksEmpty => 'Aún no hay webhooks.';

  @override
  String get zipImportFailed => 'La importación ZIP falló';

  @override
  String get aiProvidersTitle => 'Proveedores de IA';

  @override
  String get aiProvidersDescription =>
      'Configure los proveedores de IA para habilitar funciones alimentadas por AI, como análisis mejorado de ingredientes, creando recetas a partir de vídeos, ¡y más!';

  @override
  String get aiProviderSettingsTitle => 'Ajustes de proveedor de IA';

  @override
  String get aiProvidersList => 'Proveedores';

  @override
  String get aiProviderCreate => 'Crear proveedor';

  @override
  String get aiProviderEdit => 'Editar proveedor';

  @override
  String get aiDefaultProvider => 'Proveedor predeterminado';

  @override
  String get aiDefaultProviderDescription =>
      'Necesario para habilitar funciones de IA';

  @override
  String get aiAudioProvider => 'Proveedor de audio';

  @override
  String get aiAudioProviderDescription =>
      'Activa las funciones de transcripción de audio, como la creación de recetas a partir de vídeos';

  @override
  String get aiImageProvider => 'Proveedor de imágenes';

  @override
  String get aiImageProviderDescription =>
      'Permite funciones de reconocimiento de imágenes, como la creación de recetas a partir de imágenes';

  @override
  String get aiProviderName => 'Nombre del proveedor';

  @override
  String get aiApiKey => 'Clave API';

  @override
  String get aiApiKeyCreateDescription =>
      'La clave API de tu proveedor para la autenticación. Si tu servicio (por ejemplo, Ollama) no usa una clave API, todavía tienes que poner algo aquí.';

  @override
  String get aiApiKeyEditDescription =>
      'Deja esto en blanco a menos que quieras cambiarlo.';

  @override
  String get aiBaseUrl => 'URL base';

  @override
  String get aiBaseUrlDescription =>
      'Si estás usando OpenAI deja esto en blanco. Debe ser un endpoint compatible con OpenAI (por ejemplo, \"http://localhost:11434/v1\").';

  @override
  String get aiModel => 'Modelo';

  @override
  String get aiModelDescription =>
      'Qué modelo debe utilizar su proveedor de IA (por ejemplo, \"gpt-5\").';

  @override
  String get aiTimeout => 'Tiempo de espera de solicitud (segundos)';

  @override
  String get aiProviderCreated => 'Proveedor creado';

  @override
  String get aiProviderUpdated => 'Proveedor actualizado';

  @override
  String get aiProviderDeleted => 'Proveedor eliminado';

  @override
  String get aiProviderCreateFailed => 'No se pudo crear el proveedor';

  @override
  String get aiProviderUpdateFailed => 'No se pudo actualizar el proveedor';

  @override
  String get aiProviderDeleteFailed => 'No se pudo eliminar el proveedor';

  @override
  String get aiRequestHeaders => 'Encabezados de solicitud';

  @override
  String get aiRequestParams => 'Parámetros de solicitud';

  @override
  String get aiNoDefaultWarning =>
      'No ha establecido un proveedor por defecto, por lo que las características de IA están desactivadas';

  @override
  String get aiTestConnection => 'Probar conexión';

  @override
  String get aiTestSucceeded => 'Conexión correcta';

  @override
  String get aiTestFailed => 'Error de conexión';

  @override
  String get aiSupportsImages => 'Admite imágenes';

  @override
  String get aiTextOnly => 'Solo texto: no puede ser tu proveedor de imágenes';

  @override
  String get debugAiTitle => 'Depurar proveedores de IA';

  @override
  String get debugAiDescription =>
      'Usa esta página para depurar proveedores de IA. Puedes probar la conexión y ver aquí los resultados. Si tienes servicios de imagen activos, también puedes añadir una imagen.';

  @override
  String get debugParserTitle => 'Procesador';

  @override
  String get debugParserDescription =>
      'Mealie usa CRFs (Campos Condicionales Aleatorios) para analizar y procesar ingredientes. El modelo para ingredientes está basado en un conjunto de más de 100.000 ingredientes de una base de datos perteneciente a New York Times. Ya que el modelo sólo está entrenado en inglés, puede que obtengas resultados variados al utilizar otros lenguajes. Esta página es un sitio de prueba para probar el modelo.';

  @override
  String get debugIngredientText => 'Texto del ingrediente';

  @override
  String get debugTryExample => 'Prueba un ejemplo';

  @override
  String debugAverageConfidence(String value) {
    return '$value Confianza';
  }

  @override
  String get debugRunTest => 'Iniciar prueba';

  @override
  String get debugQuantity => 'Cantidad';

  @override
  String get debugUnit => 'Unidades';

  @override
  String get debugFood => 'Alimentos';

  @override
  String get debugNote => 'Comentario';

  @override
  String get debugGroup => 'Grupo';

  @override
  String get aiProviderNone => 'Ninguno';

  @override
  String aiProviderDeleteConfirm(String name) {
    return '¿Eliminar el proveedor «$name»?';
  }

  @override
  String get aiProvidersEmpty => 'Aún no hay proveedores de IA.';

  @override
  String get aiAdvanced => 'Avanzado';

  @override
  String get aiKeyLabel => 'Nombre';

  @override
  String get aiValueLabel => 'Valor';

  @override
  String get debugTitle => 'Depuración';

  @override
  String get debugParse => 'Analizar';

  @override
  String get debugParseFailed => 'No se pudo analizar el ingrediente';

  @override
  String get debugChooseImage => 'Elegir imagen';

  @override
  String get debugNoImage => 'Sin imagen (opcional)';

  @override
  String get updateTitle => 'Buscar actualizaciones';

  @override
  String get updateInstalledVersion => 'Versión instalada';

  @override
  String get updateLastCheck => 'Última comprobación';

  @override
  String get updateCheckNow => 'Comprobar ahora';

  @override
  String get updateChecking => 'Buscando actualizaciones…';

  @override
  String get updateUpToDate => 'Mealie Recipes está actualizado.';

  @override
  String updateAvailable(String version) {
    return 'La versión $version está disponible';
  }

  @override
  String get updateAvailableDescription =>
      'Hay una nueva versión de Mealie Recipes. No se instalará nada hasta que inicies tú la actualización.';

  @override
  String get updateShow => 'Ver actualización';

  @override
  String get updateLater => 'Más tarde';

  @override
  String updateDownloading(int percent) {
    return 'Descargando… $percent %';
  }

  @override
  String updateReady(String version) {
    return 'La versión $version está lista para instalarse';
  }

  @override
  String get updateInstalling => 'Instalando: la app se reiniciará enseguida…';

  @override
  String get updateManual =>
      'No se pudo instalar automáticamente. Se abrió la imagen de disco: arrastra Mealie Recipes a Aplicaciones.';

  @override
  String get updateFailed => 'La actualización falló';

  @override
  String get updateInstallNow => 'Descargar e instalar';

  @override
  String get updateRestartNow => 'Instalar y reiniciar';

  @override
  String get updateAutoTitle => 'Buscar actualizaciones al iniciar';

  @override
  String get updateAutoDescription =>
      'Solo comprueba y avisa; la instalación siempre la inicias tú.';

  @override
  String get updateBetaTitle => 'Recibir versiones beta';

  @override
  String get updateBetaDescription =>
      'También ofrece versiones preliminares para probar. Pueden contener errores.';

  @override
  String get updateNoNotes => 'Sin notas de la versión.';

  @override
  String get updateSourceHint =>
      'Las actualizaciones provienen de las versiones de GitHub de Mealie Recipes y solo se instalan si están firmadas por el desarrollador (macOS).';

  @override
  String get errorNoConnection =>
      'No se puede acceder a tu servidor de Mealie. Revisa la conexión a internet y la dirección del servidor.';

  @override
  String get errorTimeout =>
      'El servidor tardó demasiado en responder. Inténtalo de nuevo.';

  @override
  String get errorUnauthorized =>
      'Tu sesión ha caducado o el token de API ya no es válido. Vuelve a iniciar sesión en los ajustes.';

  @override
  String get errorServer =>
      'El servidor de Mealie informó de un error. Inténtalo más tarde.';

  @override
  String get errorNotFound =>
      'No se encontró en el servidor; puede que se haya eliminado.';

  @override
  String get errorCertificate =>
      'El certificado de seguridad del servidor no es de confianza.';

  @override
  String get errorGeneric => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get offlineLabel => 'Sin conexión';

  @override
  String offlineSince(String time) {
    return 'Sin conexión · actualizado $time';
  }

  @override
  String get mealplanEntryActions => 'Opciones de comida';

  @override
  String get mealplanMoveAction => 'Mover';

  @override
  String get mealplanMoveTitle => 'Mover comida';

  @override
  String get mealplanMoveDate => 'Fecha';

  @override
  String mealplanMovedTo(String date) {
    return 'Movido al $date';
  }

  @override
  String get mealplanShowWeek => 'Ver';

  @override
  String get mealplanMoveFailed => 'No se pudo mover la comida';

  @override
  String get recentlyViewedTitle => 'Vistas recientemente';

  @override
  String get recentlyViewedEmpty => 'Las recetas que abras aparecerán aquí.';

  @override
  String get recentlyViewedClear => 'Borrar historial';

  @override
  String get recentlyViewedClearMessage =>
      'Se vaciará la lista de recetas vistas recientemente en este dispositivo. Las recetas no se eliminan.';

  @override
  String get recentlyViewedClearConfirm => 'Borrar';

  @override
  String get duplicatesTitle => 'Buscador de duplicados';

  @override
  String get duplicatesScanning => 'Buscando recetas duplicadas…';

  @override
  String get duplicatesNone => 'No se encontraron recetas duplicadas.';

  @override
  String duplicatesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posibles duplicados encontrados.',
      one: '1 posible duplicado encontrado.',
    );
    return '$_temp0';
  }

  @override
  String get duplicatesIntro =>
      'Toca la receta que debe quedarse y luego combina.';

  @override
  String get duplicatesReasonSource => 'Misma fuente';

  @override
  String get duplicatesReasonName => 'Mismo nombre';

  @override
  String duplicatesReasonSimilar(int percent) {
    return 'Similar · $percent % mismos ingredientes';
  }

  @override
  String get duplicatesKeeps => 'Se queda';

  @override
  String get duplicatesWillBeDeleted => 'Se eliminará';

  @override
  String get duplicatesMerge => 'Combinar';

  @override
  String get duplicatesNotDuplicate => 'No es duplicado';

  @override
  String get duplicatesMergeTitle => '¿Combinar recetas?';

  @override
  String duplicatesMergeMessage(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se eliminarán $count recetas más',
      one: 'Se eliminará 1 receta más',
    );
    return '«$name» se queda. $_temp0.\n\nSe trasladan categorías, etiquetas, utensilios, notas, comidas planificadas de tu hogar y tu favorito. Los comentarios, la cronología y los adjuntos de las recetas eliminadas se pierden.';
  }

  @override
  String get duplicatesMerged => 'Recetas combinadas';

  @override
  String duplicatesIngredientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredientes',
      one: '1 ingrediente',
    );
    return '$_temp0';
  }

  @override
  String duplicatesResetIgnored(int count) {
    return 'Volver a mostrar pares ocultos ($count)';
  }

  @override
  String get duplicatesRescan => 'Buscar de nuevo';

  @override
  String get duplicatesOpenRecipe => 'Abrir receta';

  @override
  String get duplicatesMergeNoEditHint =>
      'No puedes editar la receta que se queda (receta ajena bloqueada o de otro hogar). Por eso no se trasladan categorías, etiquetas, utensilios ni notas; solo las comidas planificadas y tu favorito.';

  @override
  String get recipeOtherHouseholdHint =>
      'De otro hogar: allí la edición está bloqueada';

  @override
  String foodsSavedAsNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos nuevos quedaron',
      one: '1 alimento nuevo quedó',
    );
    return 'Guardado. $_temp0 como nota del ingrediente: crear alimentos requiere el permiso «El usuario puede administrar comidas, etiquetas y categorías» en Mealie.';
  }

  @override
  String get a11yRemove => 'Quitar';

  @override
  String get a11yDecrease => 'Menos';

  @override
  String get a11yIncrease => 'Más';

  @override
  String get a11yShowPassword => 'Mostrar contraseña';

  @override
  String get a11yHidePassword => 'Ocultar contraseña';

  @override
  String get a11yClearSearch => 'Borrar búsqueda';

  @override
  String get notesQueuedOffline =>
      'Sin conexión: la nota se enviará en cuanto el servidor vuelva a estar disponible.';

  @override
  String get timelineQueuedOffline =>
      'Sin conexión: se añadirá a la cronología en cuanto el servidor vuelva a estar disponible.';

  @override
  String get syncSectionName => 'Renombrado';

  @override
  String get pendingRecipesDiscard => 'Descartar';

  @override
  String get undo => 'Deshacer';

  @override
  String timerStoppedSnack(String name) {
    return 'Temporizador «$name» detenido';
  }

  @override
  String get cookFriendsEndConfirm =>
      '¿Terminar la sesión para todos? Se desconectará a todos los invitados.';

  @override
  String get weekStartSyncHint =>
      'Se guarda en Mealie: se aplica a todo tu hogar, también en la app web.';

  @override
  String get weekStartNoPermission =>
      'Viene de Mealie. Solo quien puede administrar el hogar puede cambiarlo.';

  @override
  String get assetsUnsupported329 =>
      'Mealie admite PDF, imágenes, vídeos (MP4, MOV, WebM), audio (MP3, M4A), Word/ODT/RTF, TXT, MD, CSV y JSON.';

  @override
  String get assetsRecordVideo => 'Grabar vídeo';

  @override
  String get assetsChooseVideo => 'Elegir vídeo';

  @override
  String get shoppingSearchHint => 'Buscar en la lista';

  @override
  String get shoppingSearchNoMatches =>
      'Ningún artículo coincide con la búsqueda.';

  @override
  String get mealplanServingsTitle => 'Raciones planificadas';

  @override
  String get mealplanServingsHint =>
      'Solo para esta entrada del plan de comidas; la receta no cambia. Al abrir la receta y añadirla a la lista de la compra se usan estas raciones.';

  @override
  String get calendarFeedTitle => 'Suscribirse al calendario';

  @override
  String get calendarFeedSubtitle =>
      'Mostrar el plan de comidas en Google, Apple u otro calendario';

  @override
  String get calendarFeedDescription =>
      'Suscríbete al plan de comidas de tu hogar desde Google Calendar, Calendario de Apple, Home Assistant o cualquier otra app compatible con enlaces iCal. Cualquiera con el enlace puede ver tu plan de comidas.';

  @override
  String get calendarFeedOff =>
      'El enlace del calendario está desactivado para tu hogar.';

  @override
  String get calendarFeedAskManager =>
      'Pide a alguien que pueda gestionar tu hogar que lo active.';

  @override
  String get calendarFeedTurnOn => 'Activar';

  @override
  String get calendarFeedTurnOff => 'Desactivar';

  @override
  String get calendarFeedReset => 'Restablecer enlace';

  @override
  String get calendarFeedResetHint =>
      'Restablecer o desactivar el enlace hace que las suscripciones existentes dejen de actualizarse.';

  @override
  String get calendarFeedIncludeNotes => 'Incluir notas';

  @override
  String get calendarFeedTimesHint =>
      'Toca una comida para fijar su hora. Las comidas sin hora se muestran como eventos de todo el día.';

  @override
  String get calendarFeedMealTypes => 'Tipo de comida';

  @override
  String get calendarFeedSubscribe => 'Suscribirse en el calendario';

  @override
  String get calendarFeedNoApp =>
      'No se pudo abrir ninguna app de calendario. Copia el enlace y añádelo a tu calendario como suscripción.';

  @override
  String get calendarFeedPublicHint =>
      'El enlace funciona sin iniciar sesión: compártelo solo con quienes puedan ver tu plan de comidas.';

  @override
  String get recipeShareLinkMenu => 'Enlace para compartir y código QR';

  @override
  String get recipeShareShowQr => 'Mostrar código QR';

  @override
  String get recipeShareScanQr =>
      'Escanea con la cámara del móvil para abrir esta receta';

  @override
  String get recipeShareQrShare => 'Compartir imagen';

  @override
  String get recipeShareQrFailed => 'No se pudo crear la imagen del código QR';

  @override
  String get mealplanSettingsTitle => 'Configuración del Plan de Comidas';

  @override
  String get mealDiceRulesTitle => 'Reglas del dado';

  @override
  String saveAsNewFood(String name) {
    return 'Guardar «$name» como alimento nuevo';
  }

  @override
  String get shoppingMoreOptions => 'Más opciones';

  @override
  String get shoppingFewerOptions => 'Menos opciones';

  @override
  String nameAlreadyExists(String name) {
    return 'Ya existe: $name';
  }

  @override
  String aliasBelongsTo(String alias, String name) {
    return '«$alias» ya pertenece a «$name»; mejor combina ambos.';
  }

  @override
  String get recipeMatchTitle => 'Match de recetas';

  @override
  String get recipeMatchShuffle => 'Mezclar';

  @override
  String recipeMatchCardsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas en el mazo',
      one: '1 receta en el mazo',
    );
    return '$_temp0';
  }

  @override
  String get recipeMatchNext => 'Siguiente';

  @override
  String get recipeMatchKeep => 'A la bandeja';

  @override
  String get recipeMatchKept => 'Puesta en la bandeja';

  @override
  String get recipeMatchAnyTime => 'Cualquier duración';

  @override
  String recipeMatchMaxTime(int minutes) {
    return '≤ $minutes min';
  }

  @override
  String get recipeMatchEmpty => 'No hay recetas que coincidan';

  @override
  String get recipeMatchEmptyHint => 'Cambia los filtros o vacía la bandeja.';

  @override
  String get recipeMatchResetFilters => 'Restablecer filtros';

  @override
  String get recipeMatchFlipHint => 'Toca: ingredientes · preparación';

  @override
  String get recipeMatchFlipBack => 'Girar';

  @override
  String get recipeMatchOpenRecipe => 'Receta completa';

  @override
  String get recipeMatchOnHand => 'disponible';

  @override
  String get recipeMatchTray => 'Bandeja';

  @override
  String get recipeMatchTrayEmpty =>
      'Aún vacía – arrastra una tarjeta hacia abajo';

  @override
  String recipeMatchTrayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas',
      one: '1 receta',
    );
    return '$_temp0';
  }

  @override
  String get recipeMatchClear => 'Vaciar';

  @override
  String get recipeMatchTrayHint =>
      'Se conserva hasta que la vacíes, aunque cierres el mazo.';

  @override
  String get recipeMatchRemove => 'Quitar de la bandeja';

  @override
  String get recipeMatchToMealplan => 'Al plan de comidas';

  @override
  String get recipeMatchToShopping => 'Ingredientes a la lista de compras';

  @override
  String get recipeMatchSelectIngredients => 'Seleccionar ingredientes';

  @override
  String get recipeMatchNoList => 'Primero selecciona una lista de compras.';

  @override
  String get recipeMatchList => 'Lista';

  @override
  String get recipeMatchOnHandHint =>
      'Los ingredientes disponibles ya están desmarcados.';

  @override
  String recipeMatchAddCount(int selected, int total) {
    return 'Añadir $selected de $total ingredientes';
  }

  @override
  String get recipeMatchNoDay => 'Sin día – se queda en la bandeja';

  @override
  String recipeMatchAddMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count comidas',
      one: 'Añadir 1 comida',
    );
    return '$_temp0';
  }

  @override
  String recipeMatchMealsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas añadidas',
      one: '1 comida añadida',
    );
    return '$_temp0';
  }

  @override
  String get recipeMatchSwipeUp => 'Desliza hacia arriba para abrir la bandeja';

  @override
  String get weekPlannerTitle => 'Planificar la semana';

  @override
  String get weekPlannerStepDays => 'Días';

  @override
  String get weekPlannerStepPrefs => 'Preferencias';

  @override
  String get weekPlannerStepPreview => 'Vista previa';

  @override
  String get weekPlannerDaysTitle => '¿Qué comidas debe completar la app?';

  @override
  String get weekPlannerDaysHint =>
      'Toca las casillas. Lo ya planificado se queda como está.';

  @override
  String get weekPlannerPresetWeekdays => 'Laborables';

  @override
  String get weekPlannerPlanned => 'planificado';

  @override
  String get weekPlannerMoreMeals => 'Mostrar más comidas';

  @override
  String get weekPlannerFewerMeals => 'Menos comidas';

  @override
  String weekPlannerMealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '1 comida',
    );
    return '$_temp0';
  }

  @override
  String get weekPlannerPrefsTitle => '¿En qué debe fijarse la app?';

  @override
  String get weekPlannerPrefsHint =>
      'Todo opcional: sin elegir nada, mezcla tus recetas.';

  @override
  String get weekPlannerQuick => 'Rápido entre semana';

  @override
  String weekPlannerQuickSub(int minutes) {
    return 'Lun–vie máximo $minutes min';
  }

  @override
  String get weekPlannerStale => 'Primero lo que no cocinas hace tiempo';

  @override
  String get weekPlannerStaleSub =>
      'según \"Última vez cocinado\" y el plan de comidas';

  @override
  String get weekPlannerFavorites => 'Incluir favoritos más a menudo';

  @override
  String get weekPlannerFavoritesSub => 'recetas con corazón y bien valoradas';

  @override
  String get weekPlannerVariety => 'Variedad';

  @override
  String get weekPlannerVarietySub => 'ninguna categoría dos veces seguidas';

  @override
  String get weekPlannerOnlyFrom => 'Solo de';

  @override
  String get weekPlannerDiceRules => 'Usar reglas del dado';

  @override
  String get weekPlannerDiceRulesSub =>
      'tu selección por comida de los ajustes del plan';

  @override
  String weekPlannerMatching(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recetas adecuadas',
      one: '1 receta adecuada',
    );
    return '$_temp0';
  }

  @override
  String weekPlannerForMeals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'para $count comidas',
      one: 'para 1 comida',
    );
    return '$_temp0';
  }

  @override
  String get weekPlannerSuggest => 'Proponer';

  @override
  String get weekPlannerPreviewHint =>
      'El dado cambia, el candado mantiene. Mantén pulsado un plato y arrástralo a otro día para intercambiarlos.';

  @override
  String get weekPlannerRerollAll => 'Todo nuevo';

  @override
  String get weekPlannerReroll => 'Volver a tirar';

  @override
  String get weekPlannerLock => 'Fijar';

  @override
  String get weekPlannerUnlock => 'Soltar';

  @override
  String get weekPlannerReasonNever => 'nunca cocinada';

  @override
  String get weekPlannerReasonStale => 'hace tiempo sin cocinar';

  @override
  String get weekPlannerReasonFavorite => 'Favorita';

  @override
  String get weekPlannerNoMatch => 'Ninguna receta adecuada';

  @override
  String get weekPlannerThenShopping =>
      'Después elegir ingredientes para la lista de compras';

  @override
  String get weekPlannerMostlyEmpty => 'Semana casi vacía';

  @override
  String weekPlannerMostlyEmptySub(int free, int total) {
    return '$free de $total días libres: complétalos en tres pasos.';
  }

  @override
  String get previousWeek => 'Semana anterior';

  @override
  String get nextWeek => 'Semana siguiente';

  @override
  String get weekPlannerAllDays => 'Todos los días';

  @override
  String get weekPlannerWeekend => 'Fin de semana';

  @override
  String get weekPlannerDinners => 'Cenas';

  @override
  String get weekPlannerLunches => 'Almuerzos';

  @override
  String get weekPlannerAllMeals => 'Todas las comidas';

  @override
  String get mealplanDayEmpty => 'Nada planificado';

  @override
  String get mealplanDropHere => 'Suelta aquí';

  @override
  String mealplanDayKcal(String kcal) {
    return '$kcal kcal por porción';
  }

  @override
  String mealplanDayKcalPartial(String kcal) {
    return 'al menos $kcal kcal por porción';
  }

  @override
  String get globalSearchHint => 'Buscar recetas, artículos, funciones …';

  @override
  String get globalSearchIntro =>
      'Busca recetas, artículos de la lista de compras, alimentos y libros de cocina, y también funciones y ajustes de la app, p. ej. «lista».';

  @override
  String get globalSearchFunctions => 'Funciones';

  @override
  String globalSearchNoResults(String query) {
    return 'Sin resultados para «$query»';
  }

  @override
  String get searchClear => 'Borrar búsqueda';

  @override
  String get recipeMatchPlanWeek => 'Planificar la semana con estas recetas';

  @override
  String get weekPlannerReasonTray => 'de la bandeja';

  @override
  String get emptyBrowseRecipes => 'Ver recetas';

  @override
  String get mealplanWeekShopping => 'Ingredientes de esta semana';

  @override
  String get globalSearchActions => 'Acciones';

  @override
  String globalSearchAddToList(String text) {
    return 'Añadir «$text» a la lista de compras';
  }

  @override
  String globalSearchAdded(String text) {
    return '«$text» añadido';
  }

  @override
  String get globalSearchImportUrl => 'Importar receta desde esta dirección';

  @override
  String get homeContinueCooking => 'Seguir cocinando';

  @override
  String homeCookingStep(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get homeCookingPrep => 'Preparación';

  @override
  String get homeCookingAlmostDone => 'Casi listo';

  @override
  String get homeCookingContinue => 'continuar';

  @override
  String get paneSelectRecipe => 'Elige una receta a la izquierda.';

  @override
  String get mealplanDragRecipeHint =>
      'Arrastra una receta a un día para planificarla.';

  @override
  String get desktopDropUnsupported =>
      'Estos archivos no se pueden añadir como adjuntos.';

  @override
  String desktopDropUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adjuntos añadidos',
      one: '1 adjunto añadido',
    );
    return '$_temp0';
  }

  @override
  String get desktopDropAsAttachment => 'Suelta para añadir como adjunto';

  @override
  String get printAction => 'Imprimir';

  @override
  String get mealplanPrintWeek => 'Imprimir semana';

  @override
  String get mealplanEntryCooked => 'Cocinado';

  @override
  String get recipeSearchClear => 'Borrar búsqueda';

  @override
  String get organizerShowRecipes => 'Mostrar recetas';

  @override
  String globalSearchShowAllRecipes(int count) {
    return 'Mostrar las $count recetas';
  }

  @override
  String get unnamedEntry => '(sin nombre)';

  @override
  String get mealplanWholeWeek => 'Para toda la semana';

  @override
  String get mealplanWholeWeekDropHint =>
      'Suelta aquí una comida para planificarla para toda la semana.';

  @override
  String get mealplanMovedToWholeWeek => 'Planificado para toda la semana';

  @override
  String get mealplanCookToday => 'Cocinarlo hoy';

  @override
  String get mealplanPlanWholeWeek => 'Planificar para toda la semana';

  @override
  String mealplanPlanWholeWeekRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get calendarFeedDuration => 'Duración (minutos)';

  @override
  String get calendarFeedEventDetails => 'Detalles del evento';

  @override
  String calendarFeedEventDetailsHint(String fields) {
    return 'Personaliza cómo aparecen las comidas en tu calendario. Campos: $fields';
  }

  @override
  String get calendarFeedEventTitle => 'Título del evento';

  @override
  String get calendarFeedEventDescription => 'Descripción del evento';

  @override
  String get calendarFeedEventDetailsWarning =>
      'Cambiar esto cambia el enlace del calendario: si ya te suscribiste, vuelve a suscribirte con el nuevo enlace.';

  @override
  String get stepDurationMinutes => 'Duración (minutos)';

  @override
  String stepDurationSaved(String duration) {
    return 'Duración guardada: $duration. Al editarla se usan minutos enteros.';
  }

  @override
  String get sortTotalTimeShort => 'Menor tiempo total';

  @override
  String get sortTotalTimeLong => 'Mayor tiempo total';

  @override
  String recipeCreatedBy(String name) {
    return 'Creado por $name';
  }

  @override
  String get timelineReplacePhoto => 'Reemplazar foto';

  @override
  String get pasteRecipeTitle => 'Pegar receta';

  @override
  String get pasteRecipeDescription =>
      'Pega una receta como JSON (schema.org) o el código HTML de una página web.';

  @override
  String get pasteRecipeDescription330 =>
      'Pega una receta exportada de Mealie (JSON): se importa con toda su estructura (alimentos, unidades y vínculos de pasos). También funcionan JSON (schema.org) y el código HTML de una página.';

  @override
  String get pasteRecipeHint => 'Pega aquí JSON o HTML';

  @override
  String get pasteRecipeButton => 'Pegar receta';

  @override
  String get pasteRecipeImport => 'Importar';

  @override
  String get aiPromptsTitle => 'Instrucciones de IA';

  @override
  String get aiPromptsTeaser =>
      'Personaliza las instrucciones que Mealie da a tu proveedor de IA, para todas las tareas o para cada una.';

  @override
  String get aiPromptsDescription =>
      'Personaliza las instrucciones que Mealie da a tu proveedor de IA para cada tarea. Las instrucciones de Mealie están en inglés, pero eso no cambia el idioma de tus recetas: mantienen el idioma de su origen salvo que decidas traducirlas. Puedes escribir tus instrucciones en cualquier idioma.';

  @override
  String get aiPromptsGlobal => 'Instrucciones para todas las tareas';

  @override
  String get aiPromptsGlobalDescription =>
      'Se añade a cada instrucción que genera datos de recetas, como crear recetas, analizar ingredientes o traducir. No afecta a las instrucciones del sistema.';

  @override
  String get aiPromptsGlobalPlaceholder =>
      'p. ej. Usa siempre unidades métricas.';

  @override
  String get aiPromptsList => 'Instrucciones';

  @override
  String get aiPromptSystem => 'Sistema';

  @override
  String get aiPromptSystemDescription =>
      'Esta es una instrucción del sistema. Transcribe tu material de origen lo más fielmente posible antes de convertirlo en receta, por eso no se le añaden las instrucciones generales. Cambiarla no suele ser necesario y puede hacer las importaciones menos fiables.';

  @override
  String get aiPromptAppended => 'Añadido';

  @override
  String get aiPromptOverridden => 'Reemplazado';

  @override
  String get aiPromptModeDefault => 'Predeterminado';

  @override
  String get aiPromptModeAppend => 'Añadir';

  @override
  String get aiPromptModeOverride => 'Reemplazar';

  @override
  String get aiPromptAppendDescription =>
      'Estas instrucciones se añaden a las de Mealie y tienen prioridad si ambas se contradicen.';

  @override
  String get aiPromptOverrideDescription =>
      'Tu instrucción reemplaza por completo la de Mealie, así que las futuras actualizaciones de Mealie no se aplicarán. Los datos que necesite la tarea, como tu lista de unidades, se siguen añadiendo después.';

  @override
  String get aiPromptDefaultChanged =>
      'La instrucción de Mealie ha cambiado desde que la reemplazaste. Compárala con la tuya o vuelve a la predeterminada para usar la nueva versión.';

  @override
  String get aiPromptViewDefault => 'Ver instrucción predeterminada';

  @override
  String get aiPromptHideDefault => 'Ocultar instrucción predeterminada';

  @override
  String get aiPromptSaved => 'Instrucción guardada';

  @override
  String get aiPromptSaveFailed => 'No se pudo guardar la instrucción';

  @override
  String get aiPromptTitleBuildRecipe => 'Crear receta';

  @override
  String get aiPromptTitleParseIngredients => 'Analizar ingredientes';

  @override
  String get aiPromptTitleRecipeVideo => 'Receta desde vídeo';

  @override
  String get aiPromptTitleOrganizers => 'Asignar organizadores';

  @override
  String get aiPromptTitleTranslate => 'Traducir receta';

  @override
  String get aiPromptTitleCompileSource => 'Leer material de origen';

  @override
  String get aiPromptTitleTranscribe => 'Transcribir audio';

  @override
  String get aiPromptDescBuildRecipe =>
      'Convierte el material leído de una web, foto o texto en una receta estructurada.';

  @override
  String get aiPromptDescParseIngredients =>
      'Lo usa el analizador de ingredientes con IA para separar cada ingrediente en cantidad, unidad, alimento y nota.';

  @override
  String get aiPromptDescRecipeVideo =>
      'Convierte la transcripción y la descripción de un vídeo en una receta.';

  @override
  String get aiPromptDescOrganizers =>
      'Elige las etiquetas, categorías y utensilios de una receta importada.';

  @override
  String get aiPromptDescTranslate =>
      'Traduce una receta importada al idioma que elijas.';

  @override
  String get aiPromptDescCompileSource =>
      'Lee páginas web, fotos y textos y los convierte en un registro de texto de la receta.';

  @override
  String get aiPromptDescTranscribe =>
      'Transcribe el audio cuando tu proveedor de audio no puede hacerlo directamente.';

  @override
  String get mealplanNoteHint => 'Nota (opcional)';

  @override
  String get mealplanEditTitle => 'Editar entrada';

  @override
  String get mealplanEntryTitleLabel => 'Título';

  @override
  String get mealplanEntryNoteLabel => 'Nota';

  @override
  String mealplanCreateRecipe(String name) {
    return 'Nueva receta «$name»';
  }

  @override
  String get mealplanCreateRecipeSubtitle =>
      'Crea una receta vacía, la planifica y abre el editor';

  @override
  String get importOptionsTitle => 'Opciones de importación';

  @override
  String get importOptionsHint =>
      'Cuánto hace la IA de Mealie en tu servidor al importar. Cada paso extra es una solicitud de IA propia: cuantos menos, más rápido.';

  @override
  String get importTranslateTitle => 'Traducir receta';

  @override
  String get importOrganizersTitle => 'Categorías y etiquetas';

  @override
  String get importOrganizersCreate => 'Crear nuevas';

  @override
  String get importOrganizersExisting => 'Solo existentes';

  @override
  String get importOrganizersNone => 'Ninguna';

  @override
  String get importOrganizersCreateHint =>
      'La IA asigna etiquetas, categorías y utensilios y crea los que faltan.';

  @override
  String get importOrganizersExistingHint =>
      'La IA solo usa etiquetas, categorías y utensilios que ya existen.';

  @override
  String get importOrganizersNoneHint =>
      'La receta se importa sin etiquetas, categorías ni utensilios. Mealie ejecuta el paso igualmente, así que la importación no es más rápida.';

  @override
  String get importStarting => 'Enviando al servidor…';

  @override
  String get importRunning => 'Importando receta…';

  @override
  String get aiImagesRunning => 'La IA está leyendo las páginas…';

  @override
  String get importStreamPhotosTitle => 'Importar fotos con progreso en vivo';

  @override
  String get importStreamPhotosHint =>
      'Muestra cada paso y mantiene la conexión abierta en importaciones largas. Desactívalo para subir en una sola petición como antes, p. ej. si tu proxy bloquea el streaming.';

  @override
  String get weekPlannerDiceRulesMealieSub =>
      'las reglas de Mealie de tu hogar (ajustes del plan de comidas)';

  @override
  String get syncStarted =>
      'Recargando recetas, imágenes y listas desde el servidor…';

  @override
  String get syncDone => 'Todo está actualizado';

  @override
  String get recipeReloaded => 'Receta recargada';

  @override
  String get logoutTitle => 'Cerrar sesión / cambiar de usuario';

  @override
  String get logoutConfirm =>
      'Las recetas, listas y cambios aún no sincronizados se eliminan de este dispositivo. Tus ajustes de la app y la dirección del servidor se mantienen; solo tienes que volver a iniciar sesión.';

  @override
  String get reloadRecipe => 'Recargar desde el servidor';

  @override
  String get wifiServerTitle => 'Otra dirección en Wi-Fi';

  @override
  String get wifiServerHint =>
      'Para el mismo servidor con una segunda dirección, p. ej. la IP local en casa y ZeroTier, Tailscale o un dominio fuera. En la red Wi-Fi indicada la app usa esta dirección automáticamente; en cualquier otro sitio, la URL del servidor de arriba.';

  @override
  String get wifiSsidLabel => 'Nombre de la red Wi-Fi';

  @override
  String get wifiServerUrl => 'Dirección en esta red Wi-Fi';

  @override
  String get wifiUseCurrent => 'Usar la red Wi-Fi actual';

  @override
  String get wifiNameUnavailable =>
      'No se pudo leer el nombre de la red Wi-Fi. Conéctate a la red y permite el acceso a la ubicación: Android e iOS solo muestran el nombre de la red con ese permiso.';

  @override
  String wifiServerActive(String ssid) {
    return 'Activa: dirección de la red «$ssid»';
  }

  @override
  String wifiServerStandardActive(String ssid) {
    return 'Activa: URL del servidor (no estás en «$ssid»)';
  }

  @override
  String get wifiServerRemove => 'Quitar';

  @override
  String get switchUserTitle => 'Cambiar de usuario';

  @override
  String switchUserBody(String name) {
    return '$name se queda guardado en este dispositivo, con todas las recetas, listas y cambios aún no sincronizados. Puedes volver desde tu foto de perfil o la página de inicio de sesión.';
  }

  @override
  String get allowBiometricTitle => 'Volver con el desbloqueo del dispositivo';

  @override
  String get allowBiometricHint =>
      'Face ID, huella o PIN del dispositivo en lugar de la contraseña. Cualquiera que pueda desbloquear este dispositivo podrá entrar en esta cuenta.';

  @override
  String get allow => 'Permitir';

  @override
  String unlockAccountReason(String name) {
    return 'Cambiar a $name';
  }

  @override
  String signInAs(String name) {
    return 'Iniciar sesión como $name';
  }

  @override
  String wrongAccountError(String name) {
    return 'Esa es la cuenta «$name». Inicia sesión con la cuenta guardada.';
  }

  @override
  String get accountSaveOffline =>
      'Ahora no se puede guardar la cuenta: el servidor no está disponible.';

  @override
  String get signOutRemoveTitle => 'Cerrar sesión y quitar';

  @override
  String get signOutRemoveConfirm =>
      'Se eliminan esta cuenta y todos sus datos en este dispositivo (recetas, listas, cambios aún no sincronizados). Tus ajustes de la app se mantienen.';

  @override
  String get removeSavedAccount => 'Quitar de este dispositivo';

  @override
  String removeSavedAccountConfirm(String name) {
    return '¿Quitar «$name» y todos sus datos guardados de este dispositivo? Se perderán los cambios aún no sincronizados.';
  }

  @override
  String get savedAccountsTitle => 'Cuentas guardadas';

  @override
  String get addAccount => 'Añadir otra cuenta';

  @override
  String get biometricOff => 'Dejar de usar el desbloqueo del dispositivo';

  @override
  String get orNewAccount => 'O inicia sesión con otra cuenta:';

  @override
  String get importVideoTitle => 'Enlaces de vídeo';

  @override
  String get importVideoFast => 'Rápido';

  @override
  String get importVideoThorough => 'Completo (IA)';

  @override
  String get importVideoFastHint =>
      'Mealie transcribe el vídeo y crea la receta con una sola solicitud de IA, normalmente mucho más rápido. Sin traducción ni categorías/etiquetas. Puedes activar la IA en cada importación.';

  @override
  String get importVideoThoroughHint =>
      'El interruptor de IA se activa automáticamente con enlaces de vídeo: varios pasos de IA, con traducción y categorías/etiquetas según lo configurado arriba. Tarda más.';

  @override
  String get importPresetFast => 'Rápido';

  @override
  String get importPresetThorough => 'Completo';

  @override
  String get importPresetCustom => 'Personalizado';

  @override
  String get importPresetFastTitle =>
      'El menor número de pasos de IA: la espera más corta';

  @override
  String get importPresetFastVideo =>
      'Enlaces de vídeo: Mealie transcribe el vídeo y crea la receta con una sola solicitud de IA (el interruptor de IA queda apagado).';

  @override
  String get importPresetFastTranslate =>
      'Sin traducción: la receta queda en su idioma original.';

  @override
  String get importPresetFastOrganizers =>
      'Solo se asignan categorías y etiquetas existentes; no se crean nuevas.';

  @override
  String get importPresetThoroughTitle =>
      'La importación completa con IA de Mealie: tarda más y saca el máximo';

  @override
  String get importPresetThoroughVideo =>
      'Los enlaces de vídeo se importan automáticamente con IA, en varios pasos (preparar la fuente, crear la receta…).';

  @override
  String get importPresetThoroughTranslate =>
      'La receta se traduce al idioma de importación de abajo si está en otro idioma.';

  @override
  String get importPresetThoroughOrganizers =>
      'Se asignan categorías y etiquetas adecuadas; las que faltan se crean.';

  @override
  String get importPresetCustomTitle => 'Ajusta cada opción tú mismo';

  @override
  String get importPresetCustomBody =>
      'Empiezas con lo que hacía tu elección anterior y cambias solo lo que necesites, p. ej. importaciones de vídeo rápidas pero con traducción.';

  @override
  String get sidebarPinHint =>
      'Consejo: mantén pulsado un mosaico y arrástralo a la barra lateral para fijarlo allí.';

  @override
  String get sidebarDropHere => 'Soltar aquí';

  @override
  String sidebarShortcutTitle(String name) {
    return 'Atajo para «$name»';
  }

  @override
  String sidebarShortcutPrompt(String modifier) {
    return 'Pulsa ahora la combinación de teclas que quieras, con $modifier.';
  }

  @override
  String get sidebarShortcutTaken => 'Esta combinación ya está en uso.';

  @override
  String get sidebarShortcutNone => 'Sin atajo';

  @override
  String get sidebarShortcutChange => 'Cambiar atajo';

  @override
  String get sidebarUnpin => 'Quitar de la barra lateral';

  @override
  String sidebarFull(int count) {
    return 'La barra lateral está llena: como máximo $count entradas propias.';
  }

  @override
  String get tabletSidebar => 'Barra lateral en horizontal';

  @override
  String get tabletSidebarSubtitle =>
      'Muestra la navegación a la izquierda en lugar de abajo cuando la tableta está en horizontal';

  @override
  String get filterDateCreated => 'Fecha de creación';

  @override
  String get filterDateUpdated => 'Fecha de actualización';

  @override
  String get errorUploadTooLarge =>
      'El archivo es demasiado grande para este servidor Mealie. El límite de subida del servidor se puede aumentar con MAX_UPLOAD_SIZE_MB.';

  @override
  String get recipeDownloadPdfMealie => 'Descargar PDF (diseño de Mealie)';

  @override
  String get mealplanNoteMore => 'Ver más…';

  @override
  String get mealplanNoteLess => 'Ver menos';

  @override
  String get ingredientCommonlySubstitutedWith => 'Suele sustituirse por';

  @override
  String requiresMealieVersion(String version) {
    return 'Requiere Mealie $version o posterior.';
  }

  @override
  String get apiTokensTitle => 'Tokens de API';

  @override
  String get apiTokensDescription =>
      'Administra tus API tokens para el acceso desde apps externas.';

  @override
  String get apiTokenNameLabel => 'Nombre del Token';

  @override
  String get apiTokenGenerate => 'Generar';

  @override
  String get apiTokensActive => 'TOKENS ACTIVOS';

  @override
  String get apiTokenCopyWarning =>
      'Copie este token para su uso con una aplicación externa. Este token no será visible de nuevo.';

  @override
  String get apiTokenThisApp => 'Usado por esta app';

  @override
  String get apiTokenThisAppHint =>
      'Este token mantiene la sesión de la app y no se puede eliminar aquí.';

  @override
  String apiTokenDeleteConfirm(String name) {
    return '¿Eliminar el token «$name»? Las apps que lo usan pierden el acceso de inmediato.';
  }

  @override
  String get apiTokensEmpty => 'Aún no hay tokens.';

  @override
  String apiTokenCreatedOn(String date) {
    return 'Creado el $date';
  }

  @override
  String get apiTokenCopied => 'Token copiado';

  @override
  String get qfOpHasNoValue => 'no tiene ningún valor';

  @override
  String get qfOpHasValue => 'tiene un valor';

  @override
  String get ratingHouseholdAverage => 'media del hogar';

  @override
  String get stepLinkedNotes => 'Notas vinculadas';

  @override
  String get noteFallbackTitle => 'Nota';

  @override
  String get aiPromptTitleEnrichInstructions => 'Añadir detalles de los pasos';

  @override
  String get aiPromptDescEnrichInstructions =>
      'Vincula cada paso de una receta importada con los ingredientes y notas que usa, y extrae su duración y su título.';

  @override
  String get loginAccountLocked =>
      'Cuenta bloqueada. Por favor, inténtalo de nuevo más tarde';

  @override
  String get loginPasswordDisabled =>
      'El inicio de sesión con contraseña está desactivado en este servidor. Usa un token de API.';

  @override
  String get unitSystemTitle => 'Unidades';

  @override
  String get unitSystemAsWritten => 'Como está escrito';

  @override
  String get unitSystemMetric => 'Métrico';

  @override
  String get unitSystemMetricHint => 'Métrico (g, ml)';

  @override
  String get unitSystemImperial => 'Imperial';

  @override
  String get unitSystemImperialHint => 'Imperial (tazas, o';

  @override
  String get unitSystemHint =>
      'Solo la visualización: la receta no cambia. Como en la app web de Mealie, la elección se aplica a todas las recetas de este dispositivo.';

  @override
  String get unitSystemUnavailable =>
      'Ninguna unidad de esta receta se puede convertir. Para ello, la unidad necesita una estandarización en Mealie (Alimentos y unidades → unidad → Estandarización).';

  @override
  String get shoppingCheckAll => 'Marcar todos los elementos';

  @override
  String get shoppingFullscreen => 'Pantalla completa';

  @override
  String get shoppingFullscreenExit => 'Salir de pantalla completa';

  @override
  String get shoppingUncheckAll => 'Desmarcar todos los elementos';

  @override
  String get shoppingDeleteChecked => 'Eliminar marcados';

  @override
  String get shoppingCheckAllConfirm =>
      '¿Seguro que quieres seleccionar todos los elementos?';

  @override
  String get shoppingUncheckAllConfirm =>
      '¿Seguro que quieres de-seleccionar todos los elementos?';

  @override
  String shoppingItemCheckedOff(String item) {
    return '$item marcado';
  }

  @override
  String get updateGithubUnavailable =>
      'GitHub no responde en este momento. Inténtalo de nuevo en unos minutos.';

  @override
  String get recipeMatchActionOnKeep => 'Al guardar';

  @override
  String get recipeMatchActionOnSkip => 'Al omitir';

  @override
  String get recipeMatchActionNone => 'Ninguna';

  @override
  String get recipeMatchActionsHint =>
      'Mealie ejecuta la acción elegida cada vez que pones una receta en la bandeja o la omites. Deshacer en 5 segundos la cancela.';

  @override
  String recipeMatchActionsNoPost(String type) {
    return 'Tu hogar aún no tiene ninguna acción de receta del tipo «$type».';
  }

  @override
  String get importParseAfterTitle =>
      'Analizar los ingredientes de la receta después de importarla';

  @override
  String get importParseAfterHint =>
      'Abre el analizador de ingredientes justo después de importar. La importación con IA guarda los ingredientes solo como texto en la nota.';

  @override
  String get selectDocument => 'Documento';

  @override
  String get documentTooLarge => 'El archivo es demasiado grande (máx. 10 MB).';

  @override
  String get documentUnsupported =>
      'Este tipo de archivo no es compatible. Permitidos: PDF, Word (DOCX), ODT, RTF, TXT, Markdown, HTML.';

  @override
  String get uploadOpenAIHintDocuments =>
      'También puedes subir fotos o un documento de una receta (PDF, Word, ODT, texto). Mealie lee el documento directamente. Si la receta ocupa varias páginas o archivos, añade varios: se analizan juntos con IA.';

  @override
  String get mealplanReorderConflict =>
      'El plan de comidas cambió mientras tanto y se ha recargado. Inténtalo de nuevo.';

  @override
  String get mealplanReorderFailed => 'No se pudo cambiar el orden';

  @override
  String get aiEnrichNonAiImports => 'Enriquecer importaciones sin IA';

  @override
  String get aiEnrichNonAiImportsDescription =>
      'Usa IA para mejorar las recetas importadas sin ella, por ejemplo vinculando ingredientes a los pasos y sugiriendo etiquetas';

  @override
  String get shoppingPickListTitle => '¿A qué lista?';

  @override
  String get shoppingPerIngredientListHint =>
      'Toca el icono de lista junto a un ingrediente para enviarlo a otra lista.';

  @override
  String get moveToListAction => 'Mover a otra lista';

  @override
  String get moveToListTitle => '¿A qué lista mover?';

  @override
  String movedToList(String list) {
    return 'Movido a $list';
  }

  @override
  String get moveToListOffline => 'Para mover se necesita conexión a internet.';

  @override
  String get finderOnHandModeHint =>
      'Nada seleccionado: se muestran recetas con tus ingredientes a mano. Selecciona ingredientes o utensilios para buscar algo concreto.';
}
