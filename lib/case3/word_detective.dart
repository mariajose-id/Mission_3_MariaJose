const vowels = ['a', 'i', 'u', 'e', 'o']; // 📝 List vokal didefinisikan secara global, mudah diakses.

bool isPalindrome(String word) { // 🔄 Logic Palindrome dipisah ke fungsi sendiri. Modular dan rapi!
  var lower = word.toLowerCase();
  var reversed = lower.split('').reversed.join(''); // 💡 Cara membalik String ini sangat Dart-native. Efisien!
  return lower == reversed;
}

int countVowels(String word) {
  var lower = word.toLowerCase(); // 🔍 Normalisasi input ke lowercase sangat penting untuk akurasi.
  var count = 0;

  for (var char in lower.split('')) {
    if (vowels.contains(char)) { // ✅ Pengecekan contains() lebih ringkas dan mudah dibaca.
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

  var vowelCount = countVowels(word); // 📊 Pemanggilan fungsi bersih dan hasil langsung terlihat.
  print('Jumlah Huruf Vokal: $vowelCount');
}
