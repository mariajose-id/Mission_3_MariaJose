import 'package:intl/intl.dart';

final formatter = NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp ',
  decimalDigits: 0,
);

class BankAccount {
  String owner;
  double balance;

  BankAccount(this.owner, this.balance);

  String get formattedBalance => formatter.format(balance);

  void deposit(double amount) {
    if (amount <= 0) {
      print('Jumlah setor harus lebih dari 0');
      return;
    }
    balance += amount;
    print('Setor tunai: ${formatter.format(amount)} -> Sukses');
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print('Jumlah tarik harus lebih dari 0');
      return;
    }

    if (amount > balance) {
      var shortage = amount - balance;
      print(
        'GAGAL: Maaf, saldo kamu kurang ${formatter.format(shortage)} lagi nih',
      );
      return;
    }

    balance -= amount;
    print('Sukses. Saldo tersisa: $formattedBalance');
  }
}

void main() {
  var account = BankAccount('MR STARK', 1000000.0);

  print('Halo ${account.owner}');
  print('Saldo awal: ${account.formattedBalance}');

  account.deposit(500000.0);
  print('Saldo sekarang: ${account.formattedBalance}');

  account.withdraw(2000000.0);
  account.withdraw(300000.0);

  print('----------------------------------------');
  print('Saldo akhir: ${account.formattedBalance}');
}
