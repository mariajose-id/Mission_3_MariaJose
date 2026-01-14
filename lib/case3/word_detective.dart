const vowels = ['a', 'i', 'u', 'e', 'o'];

bool isPalindrome(String word) {
  var lower = word.toLowerCase();
  var reversed = lower.split('').reversed.join('');
  return lower == reversed;
}

int countVowels(String word) {
  var lower = word.toLowerCase();
  var count = 0;

  for (var char in lower.split('')) {
    if (vowels.contains(char)) {
      count++;
    }
  }

  return count;
}

void main() {
  var word = 'Katak';

  print('Analisis Kata: "$word"');

  if (isPalindrome(word)) {
    print('Palindrome: IYA');
  } else {
    print('Palindrome: BUKAN');
  }

  var vowelCount = countVowels(word);
  print('Jumlah Huruf Vokal: $vowelCount');
}
