import 'dart:io';
import 'package:survival_rpg/player.dart';

void market() {
  bool cikis = false;
  print("--- Market ---");
  while (true) {
    print("1 - Can İksiri (+10 Sağlık) 10 Altın");
    print("2 - Can İksiri II (+20 Sağlık) 15 Altın");
    print("3 - Can İksiri III (+50 Sağlık) 35 Altın");
    print("------------------");
    print("4 - Kılıç (+10 Hasar) 10 Altın");
    print("5 - Kılıç II (+20 Hasar) 15 Altın");
    print("6 - Kılıç III (+50 Hasar) 50 Altın");
    print("       ");
    print("7 - Çıkış");

    int secim = int.parse(stdin.readLineSync()!);
    switch (secim) {
      case 1:
        if (altin < 10) {
          print("Yetersiz Altın. ${10 - altin} Altın Gerekli.");
        } else if (altin >= 10) {
          if (playerHealth <= 90) {
            altin -= 10;
            playerHealth += 10;
            print(
              "Can İksiri Alındı. Canınız +10 Dolduruldu. Yeni Canınız: $playerHealth",
            );
          } else if (playerHealth > 90) {
            print("Canınız Fazla");
          }
        }

      case 2:
        if (altin < 15) {
          print("Yetersiz Altın. ${15 - altin} Altın Gerekli");
        } else if (altin >= 15) {
          if (playerHealth <= 80) {
            altin -= 15;
            playerHealth += 20;
            print(
              "Can İksiri II Alındı. Canınız +20 Dolduruldu. Yeni Canınız: $playerHealth",
            );
          } else if (playerHealth > 80) {
            print("Canınız Çok Fazla");
          }
        }
      case 3:
        if (altin < 35) {
          print("Yetersiz Altın. ${35 - altin} Altın Gerekli");
        } else if (altin >= 35) {
          if (playerHealth <= 50) {
            altin -= 35;
            playerHealth += 50;
            print(
              "Can İksiri III Alındı. Canınız +50 Dolduruldu. Yeni Canınız: $playerHealth",
            );
          } else if (playerHealth > 50) {
            print("Canınız Çok Fazla");
          }
        }
      case 4:
        if (altin < 10) {
          print("Yetersiz Altın. ${10 - altin} Altın Gerekli.");
        } else if (altin >= 10) {
          altin -= 10;
          playerHasar += 10;
          print(
            "Kılıç Satın Alındı. Hasarınız +10 Arttırıldı. Yeni Hasarınız: $playerHasar",
          );
        }
      case 5:
        if (altin < 15) {
          print("Yetersiz Altın. ${15 - altin} Altın Gerekli.");
        } else if (altin >= 15) {
          altin -= 15;
          playerHasar += 20;
          print(
            "Kılıç II Satın Alındı. Hasarınız +20 Arttırıldı. Yeni Hasarınız: $playerHasar",
          );
        }
      case 6:
        if (altin < 50) {
          print("Yetersiz Altın. ${50 - altin} Altın Gerekli.");
        } else if (altin >= 50) {
          altin -= 50;
          playerHasar += 50;
          print(
            "Kılıç III Satın Alındı. Hasarınız +50 Arttırıldı. Yeni Hasarınız: $playerHasar",
          );
        }
      case 7:
        print("Çıkış Yapılıyor...");
        cikis = true;
      default:
        print("Hatalı Giriş Yaptınız!");
    }
    if (cikis) {
      break;
    }
  }
}
