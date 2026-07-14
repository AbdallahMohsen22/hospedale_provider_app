import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/cubits/language_cubit/language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(const LanguageInitial(ENGLISH_LOCAL)) {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final code = await CacheHelper.getAppLang();
    emit(LanguageChanged(Locale(code)));
  }

  Future<void> toggleLanguage() async {
    final current = state.locale.languageCode;
    Locale newLocale;
    if (current == 'en') {
      newLocale = const Locale('ar');
    } else if (current == 'ar') {
      newLocale = const Locale('he');
    } else {
      newLocale = const Locale('en');
    }
    await setLanguage(newLocale);
  }

  Future<void> setLanguage(Locale locale) async {
    await CacheHelper.changeAppLang(locale.languageCode);
    emit(LanguageChanged(locale));
  }
}
