import 'package:sqflite/sqflite.dart';
import '../../../../core/db/app_database.dart';
import '../models/user_model.dart';

class UserRepository {
  final dbProvider = AppDatabase.instance;

  Future<int> createUser(UserModel user) async {
    final db = await dbProvider.database;
    return await db.insert('users', user.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<UserModel?> getUserByEmail(String email) async {
    final db = await dbProvider.database;
    final maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    } else {
      return null;
    }
  }
}
