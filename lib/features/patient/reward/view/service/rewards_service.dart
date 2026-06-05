import 'package:vitala_app/features/patient/reward/view/model/point_transaction_model.dart';

class RewardsService {
  int _points = 0;
  final List<PointTransaction> _transactions = [];

  int get points => _points;
  List<PointTransaction> get transactions => _transactions;

  void addPoints(String type, int value) {
    _points += value;

    _transactions.add(
      PointTransaction(
        type: type,
        points: value,
        date: DateTime.now(),
      ),
    );

    // Firebase later
  }

  bool redeem(int value) {
    if (_points >= value) {
      _points -= value;

      _transactions.add(
        PointTransaction(
          type: "redeem",
          points: -value,
          date: DateTime.now(),
        ),
      );

      return true;
    }
    return false;
  }

  double get progress => _points / 2500;
}