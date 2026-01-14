const int currentYear = 2026;
const int targetMonth = 1; // January

const List<String> monthNames = [
  '',
  'JANUARI',
  'FEBRUARI',
  'MARET',
  'APRIL',
  'MEI',
  'JUNI',
  'JULI',
  'AGUSTUS',
  'SEPTEMBER',
  'OKTOBER',
  'NOVEMBER',
  'DESEMBER',
];

class Friend {
  String name;
  String? birthDate;

  Friend({required this.name, this.birthDate});

  bool get isValid => birthDate != null && birthDate != '';

  int? get month {
    if (!isValid) return null;
    try {
      return DateTime.parse(birthDate!).month;
    } catch (_) {
      return null;
    }
  }

  int? get year {
    if (!isValid) return null;
    try {
      return DateTime.parse(birthDate!).year;
    } catch (_) {
      return null;
    }
  }

  int? getAge(int year) {
    if (this.year == null) return null;
    return year - this.year!;
  }
}

void main() {
  var friends = [
    Friend(name: 'Budi', birthDate: '2000-01-15'),
    Friend(name: 'Siti', birthDate: '2005-01-20'),
    Friend(name: 'Andi', birthDate: null),
    Friend(name: 'Dewi', birthDate: '1998-05-10'),
    Friend(name: 'Rudi', birthDate: ''),
  ];

  print('DAFTAR ULANG TAHUN BULAN ${monthNames[targetMonth]}:');

  var count = 0;
  for (var friend in friends) {
    if (!friend.isValid) {
      print('- Data ${friend.name} tidak lengkap, dilewati...');
      continue;
    }

    if (friend.month == targetMonth) {
      count++;
      var age = friend.getAge(currentYear);
      print('$count. ${friend.name} lagi ultah. Umurnya sekarang $age tahun.');
    }
  }

  print('----------------------------------------');
  print('[Total ada $count teman yang harus kamu hubungi]');
}
