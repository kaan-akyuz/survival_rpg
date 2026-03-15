import 'dart:math';
import 'package:survival_rpg/player.dart';
import 'package:survival_rpg/gameover.dart';
import 'dart:io';

Random random = Random();

void forest() {
  List<int> ormanOlaylari = [1, 2, 3, 4];
  List<String> dusmanList = [
    "Kurt",
    "Goblin",
    "Ayı",
    "Orman Devi",
    "Gölge Boss",
  ];

  int olay = random.nextInt(ormanOlaylari.length) + 1;
  String dusman = dusmanList[random.nextInt(dusmanList.length)];
  bool savasBittimi = false;

  int kurtCan = 50;
  int kurtHasar = random.nextInt(11) + 5;
  int goblinCan = 80;
  int goblinHasar = random.nextInt(11) + 10;
  int ayiCan = 100;
  int ayiHasar = random.nextInt(11) + 15;
  int ormanDeviCan = 125;
  int ormanDeviHasar = random.nextInt(16) + 20;
  int golgeBossCan = 150;
  int golgeBossHasar = random.nextInt(21) + 20;

  void canKontrol() {
    if (playerHealth <= 0) {
      print("Maalesef Öldünüz! Oyunu Kaybettiniz!");
      savasBittimi = true;
      gameover();
    } else if (kurtCan <= 0) {
      print("Kurt Öldü! Savaşı Kazandınız!");
      print("Kazanılan Ödüller: 5 Altın, 0.5 Seviye");
      altin += 5;
      seviye += 0.5;
      aclik += 10;
      savasBittimi = true;
    } else if (goblinCan <= 0) {
      print("Goblin Öldü! Savaşı Kazandınız!");
      print("Kazanılan Ödüller: 10 Altın, 0.5 Seviye");
      altin += 10;
      seviye += 0.5;
      aclik += 7;
      savasBittimi = true;
    } else if (ayiCan <= 0) {
      print("Ayı Öldü! Savaşı Kazandınız!");
      print("Kazanılan Ödüller: 12 Altın, 1 Seviye");
      altin += 12;
      seviye += 1;
      aclik += 5;
      savasBittimi = true;
    } else if (ormanDeviCan <= 0) {
      print("Orman Devi Öldü! Savaşı Kazandınız!");
      print("Kazanılan Ödüller: 15 Altın, 2 Seviye");
      altin += 15;
      seviye += 2;
      aclik += 3;
      savasBittimi = true;
    } else if (golgeBossCan <= 0) {
      print("Gölge Boss Öldü! Savaşı Kazandınız!");
      print("Kazanılan Ödüller: 20 Altın, 3 Seviye");
      altin += 20;
      seviye += 3;
      aclik += 1;
      savasBittimi = true;
    } else {
      savasBittimi = false;
    }
  }

  print("Ormana Gidiliyor...");
  switch (olay) {
    case 1:
      bool kacmaBasarili = false;

      print("Karşına Bir $dusman Çıktı!");
      print("         ");
      while (true) {
        print("1 - Saldır");
        print("2 - Kaç");
        int secim = int.parse(stdin.readLineSync()!);

        switch (secim) {
          case 1:
            int saldiranTaraf = random.nextInt(2) + 1;
            switch (saldiranTaraf) {
              case 1:
                switch (dusman) {
                  case "Kurt":
                    playerHealth -= kurtHasar;
                    if (playerHealth < 0) {
                      playerHasar = 0;
                    }
                    print(
                      "Kurt Size $kurtHasar Hasar Verdi! Kalan Canınız: $playerHealth",
                    );
                    canKontrol();
                  case "Goblin":
                    playerHealth -= goblinHasar;
                    if (playerHealth < 0) {
                      playerHealth = 0;
                    }
                    print(
                      "Goblin Size $goblinHasar Hasar Verdii! Kalan Canınız: $playerHealth",
                    );
                    canKontrol();
                  case "Ayı":
                    playerHealth -= ayiHasar;
                    if (playerHealth < 0) {
                      playerHealth = 0;
                    }
                    print(
                      "Ayı Sİze $ayiHasar Hasar Verdi! Kalan Canınız: $playerHealth",
                    );
                    canKontrol();
                  case "Orman Devi":
                    playerHealth -= ormanDeviHasar;
                    if (playerHealth < 0) {
                      playerHealth = 0;
                    }
                    print(
                      "Orman Devi Size $ormanDeviHasar Hasar Verdi! Kalan Canınız: $playerHealth",
                    );
                    canKontrol();
                  case "Gölge Boss":
                    playerHealth -= golgeBossHasar;
                    if (playerHealth < 0) {
                      playerHealth = 0;
                    }
                    print(
                      "Gölge Boos Size $golgeBossHasar Hasar Verdi! Kalan Canınız: $playerHealth",
                    );
                    canKontrol();
                }
              case 2:
                switch (dusman) {
                  case "Kurt":
                    kurtCan -= playerHasar;
                    if (kurtCan < 0) {
                      kurtCan = 0;
                    }
                    print(
                      "Kurt'a $playerHasar Hasar Verdiniz! Kurt'un Kalan Canı: $kurtCan",
                    );
                    canKontrol();
                  case "Goblin":
                    goblinCan -= playerHasar;
                    if (goblinCan < 0) {
                      goblinCan = 0;
                    }
                    print(
                      "Goblin'e $playerHasar Hasar Verdiniz! Goblin'in Kalan Canı: $goblinCan",
                    );
                    canKontrol();
                  case "Ayı":
                    ayiCan -= playerHasar;
                    if (ayiCan < 0) {
                      ayiCan = 0;
                    }
                    print(
                      "Ayı'ya $playerHasar Hasar Verdiniz! Ayı'nın Kalan Canı: $ayiCan",
                    );
                    canKontrol();
                  case "Orman Devi":
                    ormanDeviCan -= playerHasar;
                    if (ormanDeviCan < 0) {
                      ormanDeviCan = 0;
                    }
                    print(
                      "Orman Devi'ne $playerHasar Hasar Verdiniz! Orman Devi'nin Kalan Canı: $ormanDeviCan",
                    );
                    canKontrol();
                  case "Gölge Boss":
                    golgeBossCan -= playerHasar;
                    if (golgeBossCan < 0) {
                      golgeBossCan = 0;
                    }
                    print(
                      "Gölge Boss'a $playerHasar Hasar Verdiniz! Gölge Boss'un Kalan Canı: $golgeBossCan",
                    );
                    canKontrol();
                }
            }
          case 2:
            kacmaBasarili = random.nextBool();
            if (kacmaBasarili) {
              print("Kaçmayı Başardınız!");
              aclik += 5;
              break;
            } else {
              switch (dusman) {
                case "Kurt":
                  playerHealth -= kurtHasar;
                  if (playerHealth < 0) {
                    playerHealth = 0;
                  }
                  print(
                    "Kaçmayı Başaramadınız! Kurt Size $kurtHasar Hasar Verdi. Kalan Canınız: $playerHealth",
                  );
                  canKontrol();
                case "Goblin":
                  playerHealth -= goblinHasar;
                  if (playerHealth < 0) {
                    playerHealth = 0;
                  }
                  print(
                    "Kaçmayı Başaramadınız! Goblin Size $goblinHasar Hasar Verdi. Kalan Canınız: $playerHealth",
                  );
                  canKontrol();
                case "Ayı":
                  playerHealth -= ayiHasar;
                  if (playerHealth < 0) {
                    playerHealth = 0;
                  }
                  print(
                    "Kaçmayı Başaramadınız! Ayı Size $ayiHasar Hasar Verdi. Kalan Canınız: $playerHealth",
                  );
                  canKontrol();
                case "Orman Devi":
                  playerHealth -= ormanDeviHasar;
                  if (playerHealth < 0) {
                    playerHealth = 0;
                  }
                  print(
                    "Kaçmayı Başaramadınız! Orman Devi Size $ormanDeviHasar Hasar Verdi. Kalan Canınız: $playerHealth",
                  );
                  canKontrol();
                case "Gölge Boss":
                  playerHealth -= golgeBossHasar;
                  if (playerHealth < 0) {
                    playerHealth = 0;
                  }
                  print(
                    "Kaçmayı Başaramadınız! Gölge Boss Size $golgeBossHasar Hasar Verdi. Kalan Canınız: $playerHealth",
                  );
                  canKontrol();
              }
            }

          default:
            print("Hatalı Giriş Yaptınız.");
        }
        if (kacmaBasarili) {
          break;
        }
        if (savasBittimi) {
          break;
        }
      }

    case 2:
      print("Ormanda Bir Yemek Buldunuz!");
      int yemek = random.nextInt(10) + 1;

      if (aclik == 0) {
        print("Açlığınız 0");
      } else if (aclik > 0) {
        aclik -= yemek;
        if (aclik < 0) {
          aclik = 0;
        }
        print(
          "Yemek Yediniz! Açlığınız $yemek Düşürüldü. Yeni Açlığınız: $aclik",
        );
      }

      break;
    case 3:
      print("Ormanda Hiç Bir Şey Bulamadınız!");
      break;
    case 4:
      List<int> hazineler = [1, 2, 3, 4, 5];
      int hazine = random.nextInt(hazineler.length) + 1;
      print("Ormanda Bir Hazine Buldunuz!");
      print("       ");
      print("1 - Aç");
      print("2 - Yoksay");

      int secim = int.parse(stdin.readLineSync()!);

      switch (secim) {
        case 1:
          switch (hazine) {
            case 1:
              int altinMiktari = random.nextInt(10) + 1;
              print("$altinMiktari Altın Buldunuz!");
              altin += altinMiktari;
            case 2:
              int yemek = random.nextInt(10) + 1;
              print("$yemek Yemek Buldunuz!");

              if (aclik == 0) {
                print("Açlığınız 0");
              } else if (aclik > 0) {
                aclik -= yemek;
                if (aclik < 0) {
                  aclik = 0;
                }
                print(
                  "Yemek Yediniz! Açlığınız $yemek Düşürüldü. Yeni Açlığınız $aclik",
                );
              }
            case 3:
              int xp = random.nextInt(5);
              print("$xp Xp Buldunuz. Yeni Seviyeniz: $seviye");
            case 4:
              int can = random.nextInt(50);
              print("Can İksiri Buldunuz");
              if (playerHealth == 100) {
                print("Canınız Dolu");
              } else if (playerHealth < 100) {
                playerHealth += can;
                if (playerHealth > 100) {
                  playerHealth = 100;
                }
                print("Canınız $can Arttırıldı! Yeni Canınız $playerHealth");
              }
            case 5:
              print("Hazine Boş Çıktı.");
          }
      }
      break;
    default:
      print("Bir Hata Oluştu!");
  }
}
