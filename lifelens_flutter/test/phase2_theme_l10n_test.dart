import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifelens/l10n/app_strings.dart';
import 'package:lifelens/models/app_language.dart';
import 'package:lifelens/theme/lifelens_colors.dart';
import 'package:lifelens/theme/lifelens_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all copied fonts and image assets exist in bundle', () async {
    final assetPaths = [
      'assets/fonts/atkinson_hyperlegible.ttf',
      'assets/fonts/noto_sans_devanagari.ttf',
      'assets/images/lifelens_hero_banner.jpg',
      'assets/images/lifelens_icon_fg.jpg',
    ];

    for (final path in assetPaths) {
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: 'Missing $path');
    }
  });

  test('theme matches original Warm Pearl & Jewel colors and typography', () {
    final enTheme = buildLifeLensTheme(useDevanagari: false);
    expect(enTheme.scaffoldBackgroundColor, LifeLensColors.cleanLightBg);
    expect(enTheme.colorScheme.primary, LifeLensColors.royalNavy);
    expect(enTheme.colorScheme.secondary, LifeLensColors.deepTeal);
    expect(enTheme.colorScheme.tertiary, LifeLensColors.indigoAccent);
    expect(enTheme.colorScheme.error, LifeLensColors.crimsonAlert);
    expect(enTheme.textTheme.bodyLarge?.fontFamily, 'AtkinsonHyperlegible');

    final hiTheme = buildLifeLensTheme(useDevanagari: true);
    expect(hiTheme.textTheme.bodyLarge?.fontFamily, 'NotoSansDevanagari');
  });

  test('English, Hindi, and Marathi translations are complete', () {
    for (final lang in AppLanguage.values) {
      final s = AppStrings.of(lang);
      expect(s.appName, 'LifeLens');
      expect(s.startCamera.trim(), isNotEmpty);
      expect(s.readText.trim(), isNotEmpty);
      expect(s.describeScene.trim(), isNotEmpty);
      expect(s.settings.trim(), isNotEmpty);
      expect(s.voiceCommandsSectionLabel.trim(), isNotEmpty);
      expect(s.spokenSafetySummary.trim(), isNotEmpty);
      expect(s.languageChangedTo(lang.nativeLabel), contains(lang.nativeLabel));
    }
  });
}
