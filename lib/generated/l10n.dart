// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Agency for Innovation and Digital Technologies under the President of the Republic of Tajikistan`
  String get agentii_inovatsiya {
    return Intl.message(
      'Agency for Innovation and Digital Technologies under the President of the Republic of Tajikistan',
      name: 'agentii_inovatsiya',
      desc: '',
      args: [],
    );
  }

  /// `Login via IMZO`
  String get tavassuti_imzo {
    return Intl.message(
      'Login via IMZO',
      name: 'tavassuti_imzo',
      desc: '',
      args: [],
    );
  }

  /// `Login with email`
  String get tavassuti_email {
    return Intl.message(
      'Login with email',
      name: 'tavassuti_email',
      desc: '',
      args: [],
    );
  }

  /// `No account? `
  String get net_akkaunt {
    return Intl.message(
      'No account? ',
      name: 'net_akkaunt',
      desc: '',
      args: [],
    );
  }

  /// `Create an account`
  String get registratsiya {
    return Intl.message(
      'Create an account',
      name: 'registratsiya',
      desc: '',
      args: [],
    );
  }

  /// `Authorization in the system`
  String get avtorizatsiya {
    return Intl.message(
      'Authorization in the system',
      name: 'avtorizatsiya',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get parol {
    return Intl.message(
      'Password',
      name: 'parol',
      desc: '',
      args: [],
    );
  }

  /// `Required field`
  String get required_pole {
    return Intl.message(
      'Required field',
      name: 'required_pole',
      desc: '',
      args: [],
    );
  }

  /// `Minimum 6 simbols`
  String get minimum_6_ramz {
    return Intl.message(
      'Minimum 6 simbols',
      name: 'minimum_6_ramz',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get to_close {
    return Intl.message(
      'Close',
      name: 'to_close',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get enter {
    return Intl.message(
      'Login',
      name: 'enter',
      desc: '',
      args: [],
    );
  }

  /// `Main`
  String get mainText {
    return Intl.message(
      'Main',
      name: 'mainText',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categorii {
    return Intl.message(
      'Categories',
      name: 'categorii',
      desc: '',
      args: [],
    );
  }

  /// `Get service`
  String get getService {
    return Intl.message(
      'Get service',
      name: 'getService',
      desc: '',
      args: [],
    );
  }

  /// `Document Type`
  String get documentType {
    return Intl.message(
      'Document Type',
      name: 'documentType',
      desc: '',
      args: [],
    );
  }

  /// `Service provision period`
  String get servicedate {
    return Intl.message(
      'Service provision period',
      name: 'servicedate',
      desc: '',
      args: [],
    );
  }

  /// `{subInfoData.reviewTime} (Working days)`
  String get subInfoDataReviewtime {
    return Intl.message(
      '{subInfoData.reviewTime} (Working days)',
      name: 'subInfoDataReviewtime',
      desc: '',
      args: [],
    );
  }

  /// `Fee`
  String get Sbor {
    return Intl.message(
      'Fee',
      name: 'Sbor',
      desc: '',
      args: [],
    );
  }

  /// `Online (Instant)`
  String get onlineMgnovenno {
    return Intl.message(
      'Online (Instant)',
      name: 'onlineMgnovenno',
      desc: '',
      args: [],
    );
  }

  /// `Detail Information`
  String get detailInfo {
    return Intl.message(
      'Detail Information',
      name: 'detailInfo',
      desc: '',
      args: [],
    );
  }

  /// `Authorized body`
  String get upolnomocheniOrgan {
    return Intl.message(
      'Authorized body',
      name: 'upolnomocheniOrgan',
      desc: '',
      args: [],
    );
  }

  /// `Applicants`
  String get zayaviteli {
    return Intl.message(
      'Applicants',
      name: 'zayaviteli',
      desc: '',
      args: [],
    );
  }

  /// `${subInfoData.reviewTime} (Рабочих дней)`
  String get subinfodatareviewtimeNew {
    return Intl.message(
      '\${subInfoData.reviewTime} (Рабочих дней)',
      name: 'subinfodatareviewtimeNew',
      desc: '',
      args: [],
    );
  }

  /// `State fee`
  String get gosPoshlina {
    return Intl.message(
      'State fee',
      name: 'gosPoshlina',
      desc: '',
      args: [],
    );
  }

  /// `Validity period`
  String get srokDeystviya {
    return Intl.message(
      'Validity period',
      name: 'srokDeystviya',
      desc: '',
      args: [],
    );
  }

  /// `Monthly fee`
  String get monthlySbor {
    return Intl.message(
      'Monthly fee',
      name: 'monthlySbor',
      desc: '',
      args: [],
    );
  }

  /// `Does not exists`
  String get nePrimenyaetsa {
    return Intl.message(
      'Does not exists',
      name: 'nePrimenyaetsa',
      desc: '',
      args: [],
    );
  }

  /// `exists`
  String get primenyaetsa {
    return Intl.message(
      'exists',
      name: 'primenyaetsa',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation document`
  String get podverghdayushiyDoc {
    return Intl.message(
      'Confirmation document',
      name: 'podverghdayushiyDoc',
      desc: '',
      args: [],
    );
  }

  /// `Link to supporting document`
  String get ssilkaNaDoc {
    return Intl.message(
      'Link to supporting document',
      name: 'ssilkaNaDoc',
      desc: '',
      args: [],
    );
  }

  /// `Specialization`
  String get specialization {
    return Intl.message(
      'Specialization',
      name: 'specialization',
      desc: '',
      args: [],
    );
  }

  /// `Requirements`
  String get requirement {
    return Intl.message(
      'Requirements',
      name: 'requirement',
      desc: '',
      args: [],
    );
  }

  /// `Don't exist`
  String get neImeetsa {
    return Intl.message(
      'Don\'t exist',
      name: 'neImeetsa',
      desc: '',
      args: [],
    );
  }

  /// `exists`
  String get imeetsa {
    return Intl.message(
      'exists',
      name: 'imeetsa',
      desc: '',
      args: [],
    );
  }

  /// `Limitless`
  String get neogranicheno {
    return Intl.message(
      'Limitless',
      name: 'neogranicheno',
      desc: '',
      args: [],
    );
  }

  /// `{subInfoData} (Working days)`
  String subinfodataWorkingDays(Object subInfoData) {
    return Intl.message(
      '$subInfoData (Working days)',
      name: 'subinfodataWorkingDays',
      desc: '',
      args: [subInfoData],
    );
  }

  /// `{expiryDate} (year)`
  String expirydate(Object expiryDate) {
    return Intl.message(
      '$expiryDate (year)',
      name: 'expirydate',
      desc: '',
      args: [expiryDate],
    );
  }

  /// `Service search`
  String get PoiskUslug {
    return Intl.message(
      'Service search',
      name: 'PoiskUslug',
      desc: '',
      args: [],
    );
  }

  /// `Categories of public services`
  String get categoriesGosUslug {
    return Intl.message(
      'Categories of public services',
      name: 'categoriesGosUslug',
      desc: '',
      args: [],
    );
  }

  /// `Login or create an account`
  String get voytiOrSozdatAccount {
    return Intl.message(
      'Login or create an account',
      name: 'voytiOrSozdatAccount',
      desc: '',
      args: [],
    );
  }

  /// `Centralized portal of public services`
  String get uniquePortal {
    return Intl.message(
      'Centralized portal of public services',
      name: 'uniquePortal',
      desc: '',
      args: [],
    );
  }

  /// `Navigation`
  String get navigation {
    return Intl.message(
      'Navigation',
      name: 'navigation',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get services {
    return Intl.message(
      'Services',
      name: 'services',
      desc: '',
      args: [],
    );
  }

  /// `Help`
  String get help {
    return Intl.message(
      'Help',
      name: 'help',
      desc: '',
      args: [],
    );
  }

  /// `We are in social networks`
  String get WeAreInSocialMedia {
    return Intl.message(
      'We are in social networks',
      name: 'WeAreInSocialMedia',
      desc: '',
      args: [],
    );
  }

  /// `News`
  String get news {
    return Intl.message(
      'News',
      name: 'news',
      desc: '',
      args: [],
    );
  }

  /// `Other news`
  String get otherNews {
    return Intl.message(
      'Other news',
      name: 'otherNews',
      desc: '',
      args: [],
    );
  }

  /// `Licensing organizations`
  String get licenceInfo {
    return Intl.message(
      'Licensing organizations',
      name: 'licenceInfo',
      desc: '',
      args: [],
    );
  }

  /// `Licenses {documentsCount} types of services`
  String documentscountLicence(Object documentsCount) {
    return Intl.message(
      'Licenses $documentsCount types of services',
      name: 'documentscountLicence',
      desc: '',
      args: [documentsCount],
    );
  }

  /// `Address`
  String get address {
    return Intl.message(
      'Address',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `Types of services`
  String get serviceType {
    return Intl.message(
      'Types of services',
      name: 'serviceType',
      desc: '',
      args: [],
    );
  }

  /// `List of services licensed by this organization`
  String get ListOfServicesOrg {
    return Intl.message(
      'List of services licensed by this organization',
      name: 'ListOfServicesOrg',
      desc: '',
      args: [],
    );
  }

  /// `Statistics`
  String get statistics {
    return Intl.message(
      'Statistics',
      name: 'statistics',
      desc: '',
      args: [],
    );
  }

  /// `Popular services`
  String get popularServices {
    return Intl.message(
      'Popular services',
      name: 'popularServices',
      desc: '',
      args: [],
    );
  }

  /// `Instructions`
  String get instruction {
    return Intl.message(
      'Instructions',
      name: 'instruction',
      desc: '',
      args: [],
    );
  }

  /// `Chapters`
  String get Glavi {
    return Intl.message(
      'Chapters',
      name: 'Glavi',
      desc: '',
      args: [],
    );
  }

  /// `Registration and access to user cabinet`
  String get registrationOrVkhodVCabinet {
    return Intl.message(
      'Registration and access to user cabinet',
      name: 'registrationOrVkhodVCabinet',
      desc: '',
      args: [],
    );
  }

  /// `Login to your personal account in the Electronic Services System`
  String get VkhodVPersonalCabinet {
    return Intl.message(
      'Login to your personal account in the Electronic Services System',
      name: 'VkhodVPersonalCabinet',
      desc: '',
      args: [],
    );
  }

  /// `Registration`
  String get registration {
    return Intl.message(
      'Registration',
      name: 'registration',
      desc: '',
      args: [],
    );
  }

  /// `Installing the application`
  String get downloadApp {
    return Intl.message(
      'Installing the application',
      name: 'downloadApp',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privatePolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privatePolicy',
      desc: '',
      args: [],
    );
  }

  /// `Contacts`
  String get contacts {
    return Intl.message(
      'Contacts',
      name: 'contacts',
      desc: '',
      args: [],
    );
  }

  /// `Phone number`
  String get phoneNumber {
    return Intl.message(
      'Phone number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get emailAddresss {
    return Intl.message(
      'Email',
      name: 'emailAddresss',
      desc: '',
      args: [],
    );
  }

  /// `Telegramm`
  String get telegramm {
    return Intl.message(
      'Telegramm',
      name: 'telegramm',
      desc: '',
      args: [],
    );
  }

  /// `Dushanbe city, Mira avenue, house 23/1`
  String get exactAddress {
    return Intl.message(
      'Dushanbe city, Mira avenue, house 23/1',
      name: 'exactAddress',
      desc: '',
      args: [],
    );
  }

  /// `Help and Support`
  String get nelpAndSupport {
    return Intl.message(
      'Help and Support',
      name: 'nelpAndSupport',
      desc: '',
      args: [],
    );
  }

  /// `Feedback`
  String get ObratnayaSvyaz {
    return Intl.message(
      'Feedback',
      name: 'ObratnayaSvyaz',
      desc: '',
      args: [],
    );
  }

  /// `© 2024 All rights reserved`
  String get pravo {
    return Intl.message(
      '© 2024 All rights reserved',
      name: 'pravo',
      desc: '',
      args: [],
    );
  }

  /// `User profile`
  String get profilePolzovatelya {
    return Intl.message(
      'User profile',
      name: 'profilePolzovatelya',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `My applications`
  String get moyi_zayavki {
    return Intl.message(
      'My applications',
      name: 'moyi_zayavki',
      desc: '',
      args: [],
    );
  }

  /// `My documents`
  String get moyi_documenti {
    return Intl.message(
      'My documents',
      name: 'moyi_documenti',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get viytiIzAccaunta {
    return Intl.message(
      'Log out',
      name: 'viytiIzAccaunta',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get fio {
    return Intl.message(
      'Full name',
      name: 'fio',
      desc: '',
      args: [],
    );
  }

  /// `Date of birth`
  String get birthDay {
    return Intl.message(
      'Date of birth',
      name: 'birthDay',
      desc: '',
      args: [],
    );
  }

  /// `TIN`
  String get inn {
    return Intl.message(
      'TIN',
      name: 'inn',
      desc: '',
      args: [],
    );
  }

  /// `Passport number no`
  String get nomerIseriyaPassporta {
    return Intl.message(
      'Passport number no',
      name: 'nomerIseriyaPassporta',
      desc: '',
      args: [],
    );
  }

  /// `Issued`
  String get kemVidan {
    return Intl.message(
      'Issued',
      name: 'kemVidan',
      desc: '',
      args: [],
    );
  }

  /// `Application number:`
  String get nomerZayavki {
    return Intl.message(
      'Application number:',
      name: 'nomerZayavki',
      desc: '',
      args: [],
    );
  }

  /// `Application date: `
  String get dataZayavki {
    return Intl.message(
      'Application date: ',
      name: 'dataZayavki',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation of the application`
  String get otmenaZayavki {
    return Intl.message(
      'Cancellation of the application',
      name: 'otmenaZayavki',
      desc: '',
      args: [],
    );
  }

  /// `After you cancel the application, all processes related to the application will be canceled and you will not be able to perform the following steps:\n`
  String get decsForOtmena {
    return Intl.message(
      'After you cancel the application, all processes related to the application will be canceled and you will not be able to perform the following steps:\\n',
      name: 'decsForOtmena',
      desc: '',
      args: [],
    );
  }

  /// `- renewal of application;\n`
  String get secondDesc {
    return Intl.message(
      '- renewal of application;\\n',
      name: 'secondDesc',
      desc: '',
      args: [],
    );
  }

  /// ` You will need to open a new application to re-apply.`
  String get thirdDesc {
    return Intl.message(
      ' You will need to open a new application to re-apply.',
      name: 'thirdDesc',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get potverdit {
    return Intl.message(
      'Confirm',
      name: 'potverdit',
      desc: '',
      args: [],
    );
  }

  /// `Process monitoring`
  String get monitoringProcess {
    return Intl.message(
      'Process monitoring',
      name: 'monitoringProcess',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message(
      'Status',
      name: 'status',
      desc: '',
      args: [],
    );
  }

  /// `Previous`
  String get previous {
    return Intl.message(
      'Previous',
      name: 'previous',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'ru'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
