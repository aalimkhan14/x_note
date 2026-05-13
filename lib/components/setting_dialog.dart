import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:x_note/responsive/responsive.dart';
import 'package:x_note/script/theme_controller.dart';

class SettingDialog extends StatefulWidget {
  const SettingDialog({super.key});

  @override
  State<SettingDialog> createState() => _SettingDialogState();
}

class _SettingDialogState extends State<SettingDialog> {
  String _selectedTheme = 'system';

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  void _loadTheme() async {
    final mode = await ThemeController.loadTheme();

    setState(() {
      _selectedTheme = mode == ThemeMode.light? 'light': mode == ThemeMode.dark? 'dark': 'system';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: SizedBox(
        width: Responsive.isPhone(context) ? null : 350,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 35, 20, 20),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
        
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Header
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          Theme.of(context).brightness == Brightness.dark
                              ? 'assets/svgs/dark_setting.svg'
                              : 'assets/svgs/light_setting.svg',
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'x_note_setting',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontFamily: 'Geist'),
                        ).tr(),
                      ],
                    ),
                  ),
        
                  const SizedBox(height: 25),
        
                  /// Content
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Language
                      Text('change_language').tr(),
                      const SizedBox(height: 5),
                      DropdownMenu<String>(
                        width: width,
                        selectOnly: true,
                        initialSelection: context.locale.toString(),
                        onSelected: (value) {
                          if (value != null) {
                            context.setLocale(Locale(value));
                          }
                        },
                        dropdownMenuEntries: const [
                          DropdownMenuEntry(value: "en", label: "English"),
                          DropdownMenuEntry(value: "fa", label: "دری"),
                        ],
                      ),
        
                      const SizedBox(height: 18),
        
                      /// Theme
                      Text('change_theme').tr(),
                      const SizedBox(height: 5),
                      DropdownMenu<String>(
                        width: width,
                        selectOnly: true,
                        initialSelection: _selectedTheme,
                        onSelected: (value) {
                          if(value == null )return;
        
                          setState(() {
                            _selectedTheme = value;
                          });
        
                          ThemeController.saveTheme(value);
                        },
                        dropdownMenuEntries: [
                          DropdownMenuEntry(
                            value: "system",
                            label: 'system_theme'.tr(),
                          ),
                          DropdownMenuEntry(
                            value: "light",
                            label: 'light'.tr(),
                          ),
                          DropdownMenuEntry(
                            value: "dark",
                            label: 'dark'.tr(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}