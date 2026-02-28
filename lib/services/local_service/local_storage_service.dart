import 'package:get/get.dart';
import 'package:questionnaire_app/core/utils/shared_preferences/shared_preference.dart';
import 'package:questionnaire_app/models/submission_model.dart';
import 'package:questionnaire_app/models/user_model.dart';
import 'package:sqflite/sqflite.dart';

import 'local_db_helper.dart';

/// Provides offline storage operations for questionnaire submissions.
/// Registered as a permanent GetxService so it outlives any single screen.
class LocalStorageService extends GetxService {
  static const _userTable = 'users';
  static const _submissionsTable = 'submissions';


  /// Check if user have already submitted the questionnair
  Future<List<Map<String, dynamic>>> checkAlreadySubmitted({required SubmissionModel submission}) async {
    Database database = await DBHelper.instance.database;
    final List<Map<String, dynamic>> result = await database.query(
      _submissionsTable,
      where: 'user_id = ? AND questionnaire_id = ?',
      whereArgs: [submission.userId, submission.questionnaireId],
    );
    return result;
  }

  /// Persists a new submission to SQLite and returns its row id.
  Future<int> saveSubmission(SubmissionModel submission) async {
    Database database = await DBHelper.instance.database;
    return database.insert(_submissionsTable, submission.toMap());
  }

  /// Returns all submissions ordered by most-recent first.
  Future<List<SubmissionModel>> getAllSubmissions() async {
    Database database = await DBHelper.instance.database;
    List<Map<String, dynamic>> rows = await database.query(
      _submissionsTable,
      orderBy: "id",
      where: 'user_id = ? ',
      whereArgs: [PrefUtils().getUserId()],
    );
    return rows.map(SubmissionModel.fromMap).toList();
  }

  /// Returns the total number of submissions stored.
  Future<int> getSubmissionCount() async {
    Database database = await DBHelper.instance.database;
    final result = await database.rawQuery('SELECT COUNT(*) FROM $_submissionsTable where user_id = "${PrefUtils().getUserId()}"');
    return Sqflite.firstIntValue(result) ?? 0;
  }


  /// Register New User
  Future<int> addUser(UserModel user) async {
    Database database = await DBHelper.instance.database;
    return database.insert(_userTable, user.toMap());
  }


  /// Check User Exists
  Future<List<Map<String, dynamic>>> checkUserExists({required String mobileNumber, required String password}) async {
    Database database = await DBHelper.instance.database;
    final List<Map<String, dynamic>> result = await database.query(
      _userTable,
      where: 'phone = ? AND password = ?',
      whereArgs: [mobileNumber, password],
    );
    return result;
  }

}
