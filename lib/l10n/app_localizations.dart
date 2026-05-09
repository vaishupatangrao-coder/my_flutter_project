import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('mr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TechInfo Hub'**
  String get appTitle;

  /// No description provided for @technologies.
  ///
  /// In en, this message translates to:
  /// **'IT Technologies'**
  String get technologies;

  /// No description provided for @flutter.
  ///
  /// In en, this message translates to:
  /// **'Flutter'**
  String get flutter;

  /// No description provided for @flutterDesc.
  ///
  /// In en, this message translates to:
  /// **'Flutter is used to build Android, iOS, Web and Desktop apps using a single codebase.'**
  String get flutterDesc;

  /// No description provided for @python.
  ///
  /// In en, this message translates to:
  /// **'Python'**
  String get python;

  /// No description provided for @pythonDesc.
  ///
  /// In en, this message translates to:
  /// **'Python is a powerful programming language used in AI, Data Science, Web and Automation.'**
  String get pythonDesc;

  /// No description provided for @angular.
  ///
  /// In en, this message translates to:
  /// **'Angular'**
  String get angular;

  /// No description provided for @angularDesc.
  ///
  /// In en, this message translates to:
  /// **'Angular is a frontend framework used to build dynamic web applications.'**
  String get angularDesc;

  /// No description provided for @node.
  ///
  /// In en, this message translates to:
  /// **'Node.js'**
  String get node;

  /// No description provided for @nodeDesc.
  ///
  /// In en, this message translates to:
  /// **'Node.js is used to build fast and scalable backend applications.'**
  String get nodeDesc;

  /// No description provided for @react.
  ///
  /// In en, this message translates to:
  /// **'React'**
  String get react;

  /// No description provided for @reactDesc.
  ///
  /// In en, this message translates to:
  /// **'React is a JavaScript library used to build user interfaces.'**
  String get reactDesc;

  /// No description provided for @testing.
  ///
  /// In en, this message translates to:
  /// **'Testing'**
  String get testing;

  /// No description provided for @testingDesc.
  ///
  /// In en, this message translates to:
  /// **'Testing ensures software quality using manual and automation testing.'**
  String get testingDesc;

  /// No description provided for @devops.
  ///
  /// In en, this message translates to:
  /// **'DevOps'**
  String get devops;

  /// No description provided for @devopsDesc.
  ///
  /// In en, this message translates to:
  /// **'DevOps combines development and operations to deliver software faster.'**
  String get devopsDesc;

  /// No description provided for @additionalInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Additional Information'**
  String get additionalInfoTitle;

  /// No description provided for @additionalInfoLine1.
  ///
  /// In en, this message translates to:
  /// **'Explore each technology with concise summaries and practical use cases.'**
  String get additionalInfoLine1;

  /// No description provided for @additionalInfoLine2.
  ///
  /// In en, this message translates to:
  /// **'Use search and filters to quickly find what you need.'**
  String get additionalInfoLine2;

  /// No description provided for @additionalInfoLine3.
  ///
  /// In en, this message translates to:
  /// **'Open any card to read detailed explanations.'**
  String get additionalInfoLine3;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search technologies'**
  String get searchHint;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @resultsLabel.
  ///
  /// In en, this message translates to:
  /// **'Results:'**
  String get resultsLabel;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results found.'**
  String get noResults;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get filterFavorites;

  /// No description provided for @filterMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get filterMobile;

  /// No description provided for @filterFrontend.
  ///
  /// In en, this message translates to:
  /// **'Frontend'**
  String get filterFrontend;

  /// No description provided for @filterBackend.
  ///
  /// In en, this message translates to:
  /// **'Backend'**
  String get filterBackend;

  /// No description provided for @filterTesting.
  ///
  /// In en, this message translates to:
  /// **'Testing'**
  String get filterTesting;

  /// No description provided for @filterDevops.
  ///
  /// In en, this message translates to:
  /// **'DevOps'**
  String get filterDevops;

  /// No description provided for @filterLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get filterLanguage;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @sortDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get sortDefault;

  /// No description provided for @sortAToZ.
  ///
  /// In en, this message translates to:
  /// **'A to Z'**
  String get sortAToZ;

  /// No description provided for @sortZToA.
  ///
  /// In en, this message translates to:
  /// **'Z to A'**
  String get sortZToA;

  /// No description provided for @recentlyViewed.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get recentlyViewed;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFromFavorites;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @marathi.
  ///
  /// In en, this message translates to:
  /// **'Marathi'**
  String get marathi;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @puzzleZone.
  ///
  /// In en, this message translates to:
  /// **'Puzzle Zone'**
  String get puzzleZone;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'mr':
      return AppLocalizationsMr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
