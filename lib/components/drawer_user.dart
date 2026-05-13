import 'package:flutter/material.dart';
import 'package:x_note/components/drawer_label_button.dart';
import 'package:x_note/components/drawer_profile.dart';
import 'package:x_note/components/label_dialog.dart';
import 'package:x_note/components/setting_dialog.dart';

class DrawerUser extends StatefulWidget {
  const DrawerUser({super.key});

  @override
  State<DrawerUser> createState() => _DrawerUserState();
}

class _DrawerUserState extends State<DrawerUser> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DrawerLabelButton(
          icon1: 'assets/svgs/add_label.svg',
          icon2: '',
          text: 'add_label',
          state: true,
          onTap: () {
            showDialog(
              context: context, 
              builder: (context)=> const LabelDialog()
            );
            Scaffold.of(context).closeDrawer();
          },
          onTapIcon2: () {},
        ),
        SizedBox(height: 8),
        DrawerLabelButton(
          icon1: 'assets/svgs/setting.svg',
          icon2: '',
          text: 'setting',
          state: true,
          onTap: () {
            showDialog(
              context: context, 
              builder: (context)=> SettingDialog()
            );
            Scaffold.of(context).closeDrawer();
          },
          onTapIcon2: (){} ,
        ),
        SizedBox(height: 8),
        DrawerProfile(),
      ],
    );
  }
}
