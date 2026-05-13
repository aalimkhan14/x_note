import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:x_note/cubit/labels/labels_cubit.dart';
import 'package:x_note/cubit/notes/notes_cubit.dart';
import 'package:x_note/database/db_helper.dart';
import 'package:x_note/screen/home_page.dart';
import 'package:x_note/script/theme_controller.dart';
import 'package:x_note/theme/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if(Platform.isWindows || Platform.isLinux || Platform.isMacOS){
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  await EasyLocalization.ensureInitialized();
  await ThemeController.init();

  
  await DbHelper.database;
  // print('Database created successfully');

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('fa')],
      path: 'assets/localization',
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_)=> NotesCubit()..loadNotes(),
          ),
          BlocProvider(
            create: (_)=> LabelsCubit()..loadLabels(),      
          )
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeNotifier,
      builder: (context, themeMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'X Note',

          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,

          home: HomePage(),

          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
        );
      },
    );
  }
}