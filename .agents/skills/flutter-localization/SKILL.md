---
name: flutter-localization
description: Implements and maintains Flutter localization using Flutter Intl, ARB files, and a dedicated language Cubit. Use when creating or modifying localization, changing application language, or adding localized UI text.
---

# Flutter Localization Skill

## 1. Localization Technology

- Use Flutter Intl extension.
- Use ARB files for translations.
- Use the generated `S` localization class.
- Never manually edit generated localization files.
- Use `S.of(context)` to access localized strings.
- Use `S.current` only when BuildContext is unavailable.

## 2. Language Management

- Create a dedicated `ChangeLanguageCubit`.
- The Cubit is responsible for managing and updating the application locale.
- Keep language state inside the Cubit.
- Use `S.load(locale)` to load the selected locale.
- Emit the updated locale after successfully loading it.
- Avoid managing application language through local widget state.

## 3. Application Integration

- Provide `ChangeLanguageCubit` above `MaterialApp`.
- Use `BlocBuilder<ChangeLanguageCubit, Locale>` to rebuild MaterialApp whenever the language changes.
- Set MaterialApp.locale using the current Cubit state.
- Configure localizationsDelegates using:
  - S.delegate
  - GlobalMaterialLocalizations.delegate
  - GlobalWidgetsLocalizations.delegate
  - GlobalCupertinoLocalizations.delegate
- Set supportedLocales using `S.delegate.supportedLocales`.

## 4. Default Language

- ALWAYS ask the user what the default application language should be BEFORE starting localization implementation.
- Do not assume English or Arabic.
- Configure the initial locale according to the user's answer.
- The initial language must be reflected in the Cubit's initial state.

## 5. Translation Files

- Use `intl_en.arb` for English.
- Use `intl_ar.arb` for Arabic.
- Maintain matching translation keys across all supported locales.
- Use descriptive camelCase keys.
- Every new user-facing string must be translated into all supported languages.
- Do not hardcode user-facing strings in widgets.

## 6. RTL and LTR

- Arabic must use RTL direction.
- English must use LTR direction.
- Prefer EdgeInsetsDirectional over EdgeInsets.
- Prefer AlignmentDirectional over Alignment.
- Prefer TextAlign.start and TextAlign.end.
- Ensure layouts work correctly in both directions.

## 7. Implementation Workflow

Before implementation:

1. Inspect the existing localization setup.
2. Inspect pubspec.yaml.
3. Inspect existing ARB files.
4. Check existing Cubit and dependency injection conventions.
5. Ask the user for the default language if it is not already explicitly provided for this task.

During implementation:

1. Configure Flutter Intl if necessary.
2. Create ChangeLanguageCubit.
3. Provide the Cubit above MaterialApp.
4. Integrate BlocBuilder around MaterialApp.
5. Configure localization delegates and supported locales.
6. Implement translations in ARB files.
7. Replace hardcoded UI strings.

## 8. Validation

- Verify language switching at runtime.
- Verify MaterialApp rebuilds when locale changes.
- Verify RTL and LTR behavior.
- Verify all supported languages have matching keys.
- Run localization generation if needed.
- Run flutter analyze.
