
import 'package:sqflite/sqflite.dart';
import 'package:x_note/database/db_helper.dart';

class AppDatabase {
  static Future<Database> get db async{
    return await DbHelper.database;
  }
}