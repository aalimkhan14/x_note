import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:x_note/components/profile_dialog.dart';
import 'package:x_note/theme/theme.dart';

class DrawerProfile extends StatefulWidget {
  const DrawerProfile({super.key});

  @override
  State<DrawerProfile> createState() => _DrawerProfileState();
}

class _DrawerProfileState extends State<DrawerProfile> {
  String username = 'Guest';

  late Timer timer;

  @override
  void initState() {
    super.initState();

    loadUsername();

   timer = Timer.periodic(const Duration(minutes: 1), (timer) {
  if (!mounted) return; // ✅ IMPORTANT
  setState(() {});
});
  }

  Future<void> loadUsername() async {
  final prefs = await SharedPreferences.getInstance();

  if (!mounted) return;

  setState(() {
    username = prefs.getString('fullName') == ''
        ? 'Guest'
        : prefs.getString('fullName').toString();
  });
}

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  String get greetings {
    final hour = DateTime.now().hour;

    if (hour < 12) return 'morning';
    if (hour < 17) return 'noon';
    return 'evening';
  }

  // Safe initials generator
  String get initials {
    if (username.trim().isEmpty) return '';

    final parts = username.trim().split(' ');
    if (parts.length > 1 && parts[1].isNotEmpty) {
      return (parts[0][0] + parts[1][0]).toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        Scaffold.of(context).closeDrawer();
        await showDialog(
          context: context,
          builder: (context) => const ProfileDialog(),
        );
        await loadUsername(); // refresh after dialog
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Theme.of(context).colorScheme.primary,
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                initials,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontFamily: 'Geist',
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  username,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: 'Geist',
                    height: 1.5,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                Text(
                  greetings,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontFamily: 'Geist',
                    height: 1.0,
                    color: Theme.of(context).colorScheme.normalText,
                  ),
                ).tr(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}