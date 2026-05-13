import 'package:flutter/material.dart';
import 'package:x_note/components/drawer_labels.dart';
import 'package:x_note/components/drawer_title.dart';
import 'package:x_note/components/drawer_user.dart';
import 'package:x_note/responsive/responsive.dart';
import 'package:x_note/screen/new_note.dart';
import 'package:x_note/screen/notes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          if (Responsive.isDesktop(context))
            SizedBox(
              width: 250,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    DrawerTitle(),
                    DrawerLabels(),
                    Spacer(),
                    DrawerUser(),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          Responsive.isDesktop(context)
              ? SizedBox(width: 350, child: Notes())
              : Expanded(flex: 12, child: Notes()),
          if (!Responsive.isPhone(context))
            Container(width: 1, color: Colors.black12),
          if (!Responsive.isPhone(context))
            Expanded(
              flex: 18,
              child: NewNote(),
            ),
        ],
      ),
    );
  }
}
