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
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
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
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `FitFlow`
  String get appTitle {
    return Intl.message('FitFlow', name: 'appTitle', desc: '', args: []);
  }

  /// `ELEVATE YOUR MOVEMENT`
  String get elevateYourMovement {
    return Intl.message(
      'ELEVATE YOUR MOVEMENT',
      name: 'elevateYourMovement',
      desc: '',
      args: [],
    );
  }

  /// `Select Your Goal`
  String get selectYourGoal {
    return Intl.message(
      'Select Your Goal',
      name: 'selectYourGoal',
      desc: '',
      args: [],
    );
  }

  /// `Customize your journey for precision\nperformance.`
  String get selectYourGoalSubtitle {
    return Intl.message(
      'Customize your journey for precision\nperformance.',
      name: 'selectYourGoalSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Build Muscle`
  String get buildMuscleTitle {
    return Intl.message(
      'Build Muscle',
      name: 'buildMuscleTitle',
      desc: '',
      args: [],
    );
  }

  /// `Focus on hypertrophy and\nstrength.`
  String get buildMuscleDescription {
    return Intl.message(
      'Focus on hypertrophy and\nstrength.',
      name: 'buildMuscleDescription',
      desc: '',
      args: [],
    );
  }

  /// `Get Strong`
  String get getStrongTitle {
    return Intl.message(
      'Get Strong',
      name: 'getStrongTitle',
      desc: '',
      args: [],
    );
  }

  /// `Prioritize heavy lifting and power.`
  String get getStrongDescription {
    return Intl.message(
      'Prioritize heavy lifting and power.',
      name: 'getStrongDescription',
      desc: '',
      args: [],
    );
  }

  /// `General Fitness`
  String get generalFitnessTitle {
    return Intl.message(
      'General Fitness',
      name: 'generalFitnessTitle',
      desc: '',
      args: [],
    );
  }

  /// `Balanced health and mobility.`
  String get generalFitnessDescription {
    return Intl.message(
      'Balanced health and mobility.',
      name: 'generalFitnessDescription',
      desc: '',
      args: [],
    );
  }

  /// `Weekly Availability`
  String get weeklyAvailability {
    return Intl.message(
      'Weekly Availability',
      name: 'weeklyAvailability',
      desc: '',
      args: [],
    );
  }

  /// `2 Days`
  String get twoDays {
    return Intl.message('2 Days', name: 'twoDays', desc: '', args: []);
  }

  /// `3 Days`
  String get threeDays {
    return Intl.message('3 Days', name: 'threeDays', desc: '', args: []);
  }

  /// `4 Days`
  String get fourDays {
    return Intl.message('4 Days', name: 'fourDays', desc: '', args: []);
  }

  /// `5+ Days`
  String get fivePlusDays {
    return Intl.message('5+ Days', name: 'fivePlusDays', desc: '', args: []);
  }

  /// `RECOMMENDED`
  String get recommended {
    return Intl.message('RECOMMENDED', name: 'recommended', desc: '', args: []);
  }

  /// `Optimal recovery cycle`
  String get optimalRecoveryCycle {
    return Intl.message(
      'Optimal recovery cycle',
      name: 'optimalRecoveryCycle',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueButton {
    return Intl.message('Continue', name: 'continueButton', desc: '', args: []);
  }

  /// `YOU CAN CHANGE THIS LATER IN PROFILE`
  String get changeLaterInProfile {
    return Intl.message(
      'YOU CAN CHANGE THIS LATER IN PROFILE',
      name: 'changeLaterInProfile',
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
      Locale.fromSubtags(languageCode: 'ar'),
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
