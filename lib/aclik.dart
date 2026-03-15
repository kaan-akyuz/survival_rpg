import 'package:survival_rpg/gameover.dart';
import 'package:survival_rpg/player.dart';

void aclikKontrol() {
  if(aclik >= 100)
  {
    print("Açlıktan Öldünüz...");
    gameover();
  }
}