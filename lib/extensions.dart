import 'dart:ui';

import 'models.dart';
import 'translate_hub.dart';

extension StringTranslate on String {
  /// The translation of this key in the current language, or the key itself
  /// when there is no language yet or no translation for it, so UI code never
  /// has to handle null.
  String get translate {
    final currentCode = TranslateHub.shared.current?.code;
    if (currentCode == null) return this;

    return TranslateHub.shared.translation?.translationsByCode[currentCode]?[this] ??
        this;
  }
}

extension THLanguageItemTranslate on THLanguageItem {
  TextDirection get textDirection => direction == 'ltr' ? TextDirection.ltr : TextDirection.rtl;
}