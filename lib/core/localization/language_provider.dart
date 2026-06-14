// ============================================
// Language Provider - EN/FA Switch
// ============================================

import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;
  bool get isEnglish => _locale.languageCode == 'en';
  String get currentLanguage => isEnglish ? 'English' : 'Persian';

  void setLocale(Locale locale) {
    if (_locale.languageCode != locale.languageCode) {
      _locale = locale;
      notifyListeners();
    }
  }

  void toggle() {
    _locale =
        _locale.languageCode == 'en' ? const Locale('fa') : const Locale('en');
    notifyListeners();
  }
}
