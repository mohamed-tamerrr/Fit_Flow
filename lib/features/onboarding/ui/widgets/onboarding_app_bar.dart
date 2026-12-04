import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/localization/change_language_cubit.dart';
import 'package:fit_flow/core/theme/colors.dart';
import 'package:fit_flow/core/theme/styles.dart';
import 'package:fit_flow/generated/l10n.dart';

class OnboardingAppBar extends StatelessWidget {
  const OnboardingAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(S.of(context).appTitle, style: AppStyles.plusJakartaSans20Bold),
          const _LanguageDropdownButton(),
        ],
      ),
    );
  }
}

class _LanguageDropdownButton extends StatelessWidget {
  const _LanguageDropdownButton();

  static const _languages = [
    (code: 'en', label: 'English'),
    (code: 'ar', label: 'العربية'),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedLanguage = context
        .watch<ChangeLanguageCubit>()
        .state
        .languageCode;

    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.iconBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.radioBorder, width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedLanguage,
          isDense: true,
          borderRadius: BorderRadius.circular(10),
          dropdownColor: AppColors.white,
          icon: const Padding(
            padding: EdgeInsetsDirectional.only(start: 4),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: AppColors.darkText,
            ),
          ),
          style: AppStyles.inter13SemiBold.copyWith(
            color: AppColors.darkText,
            fontWeight: FontWeight.w700,
          ),
          items: _languages
              .map(
                (lang) => DropdownMenuItem<String>(
                  value: lang.code,
                  child: Text(lang.label),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value == null) return;
            context.read<ChangeLanguageCubit>().changeLanguage(value);
          },
        ),
      ),
    );
  }
}
