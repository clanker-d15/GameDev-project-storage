class Heal {
  int x = int(random(50, 850)), y = int(random(50, 850)), healAmount = 500, counter = 1500;
  PImage healthImage = loadImage("Heal_Icon.png");

  void update() {
    if (play == true) {
      if (counter < 0) {
        image(healthImage, x, y);
      } else {
        counter--;
      }
    }
  }

  boolean isHit() {
    player.health = player.health + healAmount;
    counter = 1500;
    return true;
  }
}
