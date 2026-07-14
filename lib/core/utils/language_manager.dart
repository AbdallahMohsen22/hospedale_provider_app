// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:hospedale_provider_app/core/core.dart';

enum LanguageType {
  ENGLISH,
  ARABIC,
  HEBREW,
}

const Locale ARABIC_LOCAL = Locale("ar");
const Locale ENGLISH_LOCAL = Locale("en");
const Locale HEBREW_LOCAL = Locale("he");

extension LanguageTypeExtension on LanguageType {
  String getValue() {
    switch (this) {
      case LanguageType.ENGLISH:
        return LangConstants.english;
      case LanguageType.ARABIC:
        return LangConstants.arabic;
      case LanguageType.HEBREW:
        return LangConstants.hebrew;
    }
  }
}
