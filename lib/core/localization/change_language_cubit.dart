import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fit_flow/generated/l10n.dart';

class ChangeLanguageCubit extends Cubit<Locale> {
  ChangeLanguageCubit() : super(const Locale('en'));

  Future<void> changeLanguage(String languageCode) async {
    if (state.languageCode == languageCode) return;
    final locale = Locale(languageCode);
    await S.load(locale);
    emit(locale);
  }
}
