import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/case1/forgetful_friend.dart';

void main() {
  group('Friend', () {
    test('valid birth date', () {
      var friend = Friend(name: 'Budi', birthDate: '2000-01-15');
      expect(friend.isValid, isTrue);
      expect(friend.month, 1);
    });

    test('null birth date', () {
      var friend = Friend(name: 'Andi', birthDate: null);
      expect(friend.isValid, isFalse);
    });

    test('empty birth date', () {
      var friend = Friend(name: 'Andi', birthDate: '');
      expect(friend.isValid, isFalse);
    });

    test('calculate age', () {
      var friend = Friend(name: 'Budi', birthDate: '2000-01-15');
      expect(friend.getAge(2026), 26);
    });
  });

  group('Constants', () {
    test('current year is 2026', () {
      expect(currentYear, 2026);
    });

    test('target month is January', () {
      expect(targetMonth, 1);
    });

    test('month names work', () {
      expect(monthNames[1], 'JANUARI');
    });
  });
}
