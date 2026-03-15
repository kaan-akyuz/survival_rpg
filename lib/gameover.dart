import 'dart:io';
import 'package:survival_rpg/player.dart';
import 'package:survival_rpg/menu.dart';

void gameover() {
  print("---- Oyun Bitti ---");
  print("1 - Tekrar Başla");
  print("2 - Oyundan Çık");

  int secim = int.parse(stdin.readLineSync()!);

  switch(secim){
    case 1:
      playerHealth = 100;
      playerHasar = 10;
      altin = 50;
      aclik = 0;
      seviye = 1.0;
      print("--- Ana Menü ---");
      anaMenu();
    case 2:
      print("Oyundan Çıkılıyor...");
      exit(0);

  }
}