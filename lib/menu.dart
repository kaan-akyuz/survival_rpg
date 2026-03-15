import 'dart:io';

import 'package:survival_rpg/forest.dart';
import 'package:survival_rpg/player.dart';
import 'package:survival_rpg/market.dart';
import 'package:survival_rpg/aclik.dart';

void anaMenu() {
  print("--- Ana Menü ---");
  while (true) {
    print("1 - Ormana Git");
    print("2 - Market");
    print("3 - Karakter Bilgisi");
    print("4 - Oyundan Çık");

    int secim = int.parse(stdin.readLineSync()!);

    switch (secim) {
      case 1:
        forest();
        aclik += 5;
        aclikKontrol();
      case 2:
        market();
      case 3:
        player();
      case 4:
        print("Oyundan Çıkılıyor...");
        exit(0);

      default:
        print("Geçersiz Seçim! Lütfen Tekrar Deneyin.");
    }
    aclikKontrol();

  }
}
