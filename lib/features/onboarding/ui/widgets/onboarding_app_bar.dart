import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/theme/colors.dart';
import 'package:fit_flow/core/theme/styles.dart';

class OnboardingAppBar extends StatelessWidget {
  const OnboardingAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('FitFlow', style: AppStyles.plusJakartaSans20Bold),
          const _LanguageDropdownButton(),
        ],
      ),
    );
  }
}

class _LanguageDropdownButton extends StatefulWidget {
  const _LanguageDropdownButton();

  @override
  State<_LanguageDropdownButton> createState() =>
      _LanguageDropdownButtonState();
}

class _LanguageDropdownButtonState extends State<_LanguageDropdownButton> {
  String _selectedLanguage = 'en';

  static const _languages = [
    (code: 'en', label: 'English'),
    (code: 'ar', label: 'العربية'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedLanguage,
          isDense: true,
          borderRadius: BorderRadius.circular(8),
          dropdownColor: AppColors.white,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: AppColors.mutedText,
          ),
          style: AppStyles.inter13SemiBold.copyWith(color: AppColors.mutedText),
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
            setState(() => _selectedLanguage = value);
          },
        ),
      ),
    );
  }
}
