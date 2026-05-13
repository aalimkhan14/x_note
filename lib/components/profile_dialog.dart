import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:x_note/responsive/responsive.dart';
import 'package:x_note/theme/theme.dart';

class ProfileDialog extends StatefulWidget {
  const ProfileDialog({super.key});

  @override
  State<ProfileDialog> createState() => _ProfileDialogState();
}

class _ProfileDialogState extends State<ProfileDialog> {

  late TextEditingController fullName = TextEditingController();

void loadUsername() async {
  final prefs = await SharedPreferences.getInstance();
  final name = prefs.getString('fullName') ?? '';

  setState(() {
    fullName.text = name;
  });
}

  void setUsername() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('fullName', fullName.text);
}

  @override
void dispose() {
  fullName.dispose();
  super.dispose();
}

  @override
  void initState() {
    super.initState();

    loadUsername();
  }


  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.transparent),
      ),
      child: SizedBox(
        width: Responsive.isPhone(context)? null : 350,
        child: Padding(
          padding: EdgeInsetsGeometry.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(Theme.of(context).brightness == Brightness.dark ? 'assets/svgs/dark_big_XNote.svg' : 'assets/svgs/big_XNote.svg'),
              SizedBox(height: 20),
              Text(
                'welcome',
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall?.copyWith(fontFamily: 'Geist'),
              ).tr(),
              SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('fullname').tr(),
                  SizedBox(height: 4),
                  TextField(
                    controller: fullName,
                    autofocus: true,
                    cursorColor: Theme.of(context).colorScheme.onPrimaryContainer,
                    decoration: InputDecoration(
                      hint: Text('fullname').tr(),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 10,
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1,
                          color: Theme.of(context).colorScheme.outlineInputBorder,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1,
                          color: Theme.of(context).colorScheme.outlineInputBorder,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.onPrimaryContainer,
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                ),
                onPressed: () {
                  setUsername();
                  Navigator.pop(context);
                },
                child: Text(
                  'continue',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: 'Geist',
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ).tr(),
              ),
              SizedBox(height: 8,),
              Text(
                'terms_policy',
                textAlign: TextAlign.center,
                style: Theme.of(context,).textTheme.bodySmall?.copyWith(
                  fontFamily: 'Geist',
                ),
              ).tr(),
            ],
          ),
        ),
      ),
    );
  }
}
