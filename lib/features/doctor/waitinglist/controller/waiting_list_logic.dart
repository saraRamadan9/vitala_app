import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
enum PatientStatus { notified, waiting }
enum WaitingListFilter { all, today, thisWeek }

class WaitingPatient {
  final int? id;
  final String name;
  final DateTime joinedDate;
  final DateTime appointmentDate;
  final String appointmentTime;
  final PatientStatus status;

  WaitingPatient({
    this.id,
    required this.name,
    required this.joinedDate,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
  });

  factory WaitingPatient.fromMap(Map<String, dynamic> map) {
    return WaitingPatient(
      id: map['id'] as int?,
      name: map['name'] as String,
      joinedDate: DateTime.parse(map['joined_date'] as String),
      appointmentDate: DateTime.parse(map['appointment_date'] as String),
      appointmentTime: map['appointment_time'] as String,
      status: map['status'] == 'notified' ? PatientStatus.notified : PatientStatus.waiting,
    );
  }

  Map<String, dynamic> toMap() => {
    if (id != null) 'id': id,
    'name': name,
    'joined_date': joinedDate.toIso8601String(),
    'appointment_date': appointmentDate.toIso8601String(),
    'appointment_time': appointmentTime,
    'status': status == PatientStatus.notified ? 'notified' : 'waiting',
  };

  WaitingPatient copyWith({PatientStatus? status}) => WaitingPatient(
    id: id, name: name, joinedDate: joinedDate,
    appointmentDate: appointmentDate, appointmentTime: appointmentTime,
    status: status ?? this.status,
  );
}

class WaitingListDatabase {
  static Database? _db;
  static const _table = 'waiting_patients';

  static Future<Database> get database async {
    _db ??= await _init();
    return _db!;
  }

  static Future<Database> _init() async {
    final path = join(await getDatabasesPath(), 'waiting_list.db');
    return openDatabase(path, version: 1, onCreate: (db, _) async {
      await db.execute('''
        CREATE TABLE $_table (
          id               INTEGER PRIMARY KEY AUTOINCREMENT,
          name             TEXT NOT NULL,
          joined_date      TEXT NOT NULL,
          appointment_date TEXT NOT NULL,
          appointment_time TEXT NOT NULL,
          status           TEXT NOT NULL DEFAULT 'waiting'
        )
      ''');
      final now = DateTime.now();
      for (final row in [
        {'name':'Arjun Singh',     'joined_date':now.subtract(const Duration(days:7)).toIso8601String(), 'appointment_date':now.toIso8601String(),                          'appointment_time':'09:00 AM','status':'notified'},
        {'name':'Sarah Jenkins',   'joined_date':now.subtract(const Duration(days:7)).toIso8601String(), 'appointment_date':now.toIso8601String(),                          'appointment_time':'11:30 AM','status':'waiting'},
        {'name':'Michael Chen',    'joined_date':now.subtract(const Duration(days:6)).toIso8601String(), 'appointment_date':now.add(const Duration(days:1)).toIso8601String(),'appointment_time':'02:15 PM','status':'waiting'},
        {'name':'Elena Rodriguez', 'joined_date':now.subtract(const Duration(days:6)).toIso8601String(), 'appointment_date':now.add(const Duration(days:1)).toIso8601String(),'appointment_time':'04:00 PM','status':'notified'},
        {'name':'James Patel',     'joined_date':now.subtract(const Duration(days:5)).toIso8601String(), 'appointment_date':now.add(const Duration(days:5)).toIso8601String(),'appointment_time':'10:00 AM','status':'waiting'},
        {'name':'Lena Murray',     'joined_date':now.subtract(const Duration(days:5)).toIso8601String(), 'appointment_date':now.add(const Duration(days:5)).toIso8601String(),'appointment_time':'01:00 PM','status':'waiting'},
      ]) { await db.insert(_table, row); }
    });
  }

  static Future<List<WaitingPatient>> getAllPatients() async {
    final rows = await (await database).query(_table, orderBy: 'id ASC');
    return rows.map(WaitingPatient.fromMap).toList();
  }

  static Future<List<WaitingPatient>> getTodayPatients() async {
    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day).toIso8601String();
    final end   = DateTime(today.year, today.month, today.day, 23, 59, 59).toIso8601String();
    final rows  = await (await database).query(_table,
      where: 'appointment_date BETWEEN ? AND ?', whereArgs: [start, end]);
    return rows.map(WaitingPatient.fromMap).toList();
  }

  static Future<List<WaitingPatient>> getThisWeekPatients() async {
    final now   = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1));
    final end   = start.add(const Duration(days: 6));
    final rows  = await (await database).query(_table,
      where: 'appointment_date BETWEEN ? AND ?',
      whereArgs: [
        DateTime(start.year, start.month, start.day).toIso8601String(),
        DateTime(end.year,   end.month,   end.day, 23, 59, 59).toIso8601String(),
      ]);
    return rows.map(WaitingPatient.fromMap).toList();
  }

  static Future<void> updatePatientStatus(int id, PatientStatus status) async =>
    (await database).update(_table,
      {'status': status == PatientStatus.notified ? 'notified' : 'waiting'},
      where: 'id = ?', whereArgs: [id]);

  static Future<void> notifyAllWaiting() async =>
    (await database).update(_table, {'status': 'notified'},
      where: 'status = ?', whereArgs: ['waiting']);

  static Future<void> deletePatient(int id) async =>
    (await database).delete(_table, where: 'id = ?', whereArgs: [id]);

  static Future<int> getTotalCount() async {
    final result = await (await database).rawQuery('SELECT COUNT(*) as c FROM $_table');
    return Sqflite.firstIntValue(result) ?? 0;
  }
}

class WaitingListController {
  final void Function(void Function()) setState;
  WaitingListController({required this.setState});

  List<WaitingPatient> patients    = [];
  WaitingListFilter activeFilter   = WaitingListFilter.all;
  bool isLoading                   = false;
  bool isNotifyingAll              = false;
  int  totalCount                  = 0;

  Future<void> loadPatients() async {
    setState(() => isLoading = true);
    try {
      patients = switch (activeFilter) {
        WaitingListFilter.today    => await WaitingListDatabase.getTodayPatients(),
        WaitingListFilter.thisWeek => await WaitingListDatabase.getThisWeekPatients(),
        WaitingListFilter.all      => await WaitingListDatabase.getAllPatients(),
      };
      totalCount = await WaitingListDatabase.getTotalCount();
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> setFilter(WaitingListFilter filter) async {
    setState(() => activeFilter = filter);
    await loadPatients();
  }

  Future<void> bookPatient(BuildContext context, int id) async {
  await WaitingListDatabase.updatePatientStatus(id, PatientStatus.notified);

  setState(() {
    final i = patients.indexWhere((p) => p.id == id);
    if (i != -1) {
      patients[i] = patients[i].copyWith(
        status: PatientStatus.notified,
      );
    }
  });
  

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Patient booked successfully'),
    ),
  );
  GoRouter.of(context).pushNamed(
  AppRoutes.Patientappointment,
);
}

  Future<void> removePatient(BuildContext context, int id) async {
  await WaitingListDatabase.deletePatient(id);

  setState(() {
    patients.removeWhere((p) => p.id == id);
    if (totalCount > 0) totalCount--;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Patient removed successfully'),
    ),
  );
}

  Future<void> notifyAllPatients(
  BuildContext context,
) async { 
    setState(() => isNotifyingAll = true);
    await WaitingListDatabase.notifyAllWaiting();
    setState(() {
      patients = patients.map((p) => p.copyWith(status: PatientStatus.notified)).toList();
      isNotifyingAll = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text(
      'All waiting patients notified successfully',
    ),
  ),
);
  }
}
