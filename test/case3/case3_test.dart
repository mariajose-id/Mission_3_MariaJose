import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/case3/word_detective.dart';

void main() {
  group('isPalindrome', () {
    test('Katak is palindrome', () {
      expect(isPalindrome('Katak'), isTrue);
    });

    test('KAYAK is palindrome', () {
      expect(isPalindrome('KAYAK'), isTrue);
    });

    test('hello is not palindrome', () {
      expect(isPalindrome('hello'), isFalse);
    });
  });

  group('countVowels', () {
    test('Katak has 2 vowels', () {
      expect(countVowels('Katak'), 2);
    });

    test('AEIOU has 5 vowels', () {
      expect(countVowels('AEIOU'), 5);
    });

    test('rhythm has 0 vowels', () {
      expect(countVowels('rhythm'), 0);
    });
  });

  group('vowels', () {
    test('has 5 vowels', () {
      expect(vowels.length, 5);
    });
  });
}
