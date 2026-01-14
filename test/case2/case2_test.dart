import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/case2/future_ceo.dart';

void main() {
  group('BankAccount', () {
    test('create account', () {
      var account = BankAccount('Stark', 1000000);
      expect(account.owner, 'Stark');
      expect(account.balance, 1000000);
    });

    test('deposit increases balance', () {
      var account = BankAccount('Stark', 1000000);
      account.deposit(500000);
      expect(account.balance, 1500000);
    });

    test('withdraw decreases balance', () {
      var account = BankAccount('Stark', 1000000);
      account.withdraw(200000);
      expect(account.balance, 800000);
    });

    test('withdraw fails when not enough', () {
      var account = BankAccount('Stark', 1000000);
      account.withdraw(2000000);
      expect(account.balance, 1000000);
    });
  });
}
