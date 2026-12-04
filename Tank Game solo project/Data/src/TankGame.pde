Tank player;
HeavyEnemy H_enemy;
Heal healthPack;

import processing.video.*;
Movie particleSample, legacyMovementSample, detailsSample, normalBulletSample, armorBulletSample, normalRocketSample, guidedRocketSample, DefaultArmorSample, explosiveArmorSample, heavyArmorSample;

import processing.sound.*;
SoundFile shoot1, shoot2, shoot3, idle, move;

PImage mouse, reloadMouse, defaultBullet, armorBullet, defaultRocket, guidedRocket, defaultArmor, explosiveArmor, heavyArmor, plazaIcon, plaza, city1Icon, city1, city2Icon, city2;
int tankOffScreen, ax, ay, detailLevel, menuScreen, bulletType, rocketType, armorType, map, rocketCount;
boolean play, pause, legacyMovement, particles, sound;

ArrayList<HeavyEnemy> H_enemies = new ArrayList<HeavyEnemy>();
ArrayList<Heal> healPack = new ArrayList<Heal>();
ArrayList<Bullet> bullets = new ArrayList<Bullet>();
ArrayList<Rocket> rockets = new ArrayList<Rocket>();
ArrayList<Barrier> barriers = new ArrayList<Barrier>();

void setup() {
  size(925, 925);
  play = false;
  pause = false;
  legacyMovement = false;
  particles = true;
  sound = true;
  detailLevel = 3;
  menuScreen = 1;
  bulletType = 1;
  rocketType = 1;
  armorType = 1;
  map = 1;

  ax = mouseX + 15;
  ay = mouseY + 15;

  player = new Tank();
  H_enemy = new HeavyEnemy(0, 0);
  healthPack = new Heal();
  H_enemies.add(new HeavyEnemy(int(random(width)), -60));

  mouse = loadImage("crossHair.png");
  reloadMouse = loadImage("ReloadCrosshair.png");
  //plazaIcon = loadImage("");
  //plaza = loadImage("");
  //city1Icon = loadImage("");
  //city1 = loadImage("");
  //city2Icon = loadImage("");
  //city2 = loadImage("");

  defaultBullet = loadImage("DefaultBulletIcon.png");
  armorBullet = loadImage("ArmorPiercingIcon.png");
  defaultRocket = loadImage(""); // Remake Rocket model
  //guidedRocket = loadImage("");
  //defaultArmor = loadImage("");
  //reactiveArmor = loadImage("");
  //heavyArmor = loadImage("");

  //shoot1 = new SoundFile(this, "");
  //shoot2 = new SoundFile(this, "");
  //shoot3 = new SoundFile(this, "");
  //idle = new SoundFile(this, "");
  //move = new SoundFile(this, "");

  //particleSample = new Movie(this, "");
  //legacyMovementSample = new Movie(this, "");
  //detailsSample = new Movie(this, "");
  //normalBulletSample = new Movie(this, "");
  //armorBulletSample = new Movie(this, "");
  //normalRocketSample = new Movie(this, "");
  //guidedRocketSample = new Movie(this, "");
  //defaultArmorSample = new Movie(this, "");
  //explosiveArmorSample = new Movie(this, "");
  //heavyArmorSample = new Movie(this, "");
}

void draw() {
  if (play == false) {
    background(0);

    if (menuScreen == 1) {
      startScreen();
    } else if (menuScreen == 2) {
      settingsScreen();
    } else if (menuScreen == 3) {
      controlsScreen();
    } else if (menuScreen == 4) {
      creditsScreen();
    }
  }

  if (play == true) {
    noCursor();
    background(255);

    if (map == 1) {
      //image(plaza, 0, 0);
    } else if (map == 2) {
      //image(city1, 0, 0);
    } else if (map == 3) {
      //image(city2, 0, 0);
    }

    player.update();
    player.display();

    infoPanel();

    if (player.health<1) {
      gameOver();
    }
    if (player.shootType == 1) {
      if (player.ammo > 0) {
        image(mouse, mouseX, mouseY);
      } else {
        image(reloadMouse, mouseX, mouseY);
      }
    } else {
      if (player.rocketAmmo > 0) {
        image(mouse, mouseX, mouseY);
      } else {
        image(reloadMouse, mouseX, mouseY);
      }
    }
  }

  for (int i = bullets.size() - 1; i >= 0; i--) {
    Bullet b = bullets.get(i);
    b.update();
    b.display();

    if (b.isOffScreen()) {
      bullets.remove(i);
    }
  }

  for (int i = rockets.size() - 1; i >= 0; i--) {
    Rocket r = rockets.get(i);
    rocketCount = 1;
    r.update();
    r.display();

    if (r.isOffScreen()) {
      rocketCount = 0;
      rockets.remove(i);
    }
  }
}

void mousePressed() {
  if (mouseButton == LEFT) {
    if (play == true) {
      if (pause == false) {
        if (player.shootType == 1) {
          if (player.ammo > 0) {
            bullets.add(new Bullet(player.x, player.y));
            player.shoot();
            // shoot1.play();
          }
        } else if (player.shootType == 2) {
          if (player.rocketAmmo > 0) {
            if (rocketType == 2) {
              if (rocketCount != 1) {
                rockets.add(new Rocket(player.x, player.y));
                player.shoot();
                // shoot2.play();
              }
            } else {
              rockets.add(new Rocket(player.x, player.y));
              player.shoot();
              // shoot2.play();
            }
          }
        }
      }
    } else {
      if (menuScreen == 1) {
        if (mouseX > 20 && mouseX < 160 && mouseY > 768 && mouseY < 811) {
          menuScreen = 2;
        }
        if (mouseX > 20 && mouseX < 168 && mouseY > 817 && mouseY < 857) {
          menuScreen = 3;
        }
        if (mouseX > 20 && mouseX < 145 && mouseY > 863 && mouseY < 903) {
          menuScreen = 4;
        }

        if (mouseX > 645 && mouseX < 720 && mouseY > 753 && mouseY < 778) {
          bulletType = 1;
        }
        if (mouseX > 735 && mouseX < 810 && mouseY > 753 && mouseY < 778) {
          bulletType = 2;
        }

        if (mouseX > 645 && mouseX < 720 && mouseY > 805 && mouseY < 830) {
          rocketType = 1;
        }
        if (mouseX > 735 && mouseX < 810 && mouseY > 805 && mouseY < 830) {
          rocketType = 2;
        }

        if (mouseX > 645 && mouseX < 720 && mouseY > 860 && mouseY < 900) {
          armorType = 1;
        }
        if (mouseX > 735 && mouseX < 810 && mouseY > 860 && mouseY < 900) {
          armorType = 2;
        }
        if (mouseX > 825 && mouseX < 900 && mouseY > 860 && mouseY < 900) {
          armorType = 3;
        }
      } else if (menuScreen == 2) {
        // Settings Buttons
        if (mouseX > 200 && mouseX < 400 && mouseY > 240 && mouseY < 270) {
          legacyMovement = !legacyMovement;
        }

        if (mouseX > 200 && mouseX < 300 && mouseY > 280 && mouseY < 310) {
          particles = !particles;
        }

        if (mouseX > 200 && mouseX < 277 && mouseY > 320 && mouseY < 350) {
          sound = !sound;
        }
      }
    }
  }
}

void mouseWheel (MouseEvent event) {
  if (play == true) {
    float e = event.getCount();

    if (e > 0) {
      if (player.shootType == 1) {
        player.shootType = 2;
      } else {
        player.shootType = 1;
      }
    } else if (player.shootType == 2) {
      player.shootType = 1;
    } else {
      player.shootType = 2;
    }
  }
}

void keyPressed() {
  if (play == false) {
    if (menuScreen == 1) {
      if (key == ENTER) play = true;
    } else if (menuScreen != 1) {
      if (key == 'e' || key == 'E') menuScreen = 1;
    }
  }

  if (play == true) {
    if (key == 'w' || key == 'W') player.movingForward = true;
    if (key == 's' || key == 'S') player.movingBackward = true;
    if (keyCode == 38) player.movingForward = true;
    if (keyCode == 40) player.movingBackward = true;

    if (legacyMovement == true) {
      if (key == 'a' || key == 'A') player.movingLeft = true;
      if (key == 'd' || key == 'D') player.movingRight = true;
      if (keyCode == 37) player.movingLeft = true;
      if (keyCode == 39) player.movingRight = true;
    } else {
      if (key == 'a' || key == 'A') player.turningLeft = true;
      if (key == 'd' || key == 'D') player.turningRight = true;
      if (keyCode == 37) player.turningLeft = true;
      if (keyCode == 39) player.turningRight = true;
    }

    if (keyCode == 49) player.shootType = 1;
    if (keyCode == 50) player.shootType = 2;

    if (key == 'p' || key == 'P') {
      pause();
    }

    if (key == 'r' || key == 'R') {
      if (player.shootType == 1) {
        if (bulletType == 1) {
          if (player.ammo < 12 && player.ammo > 0) {
            player.ammo == 0;
          }
        } else {
          if (player.ammo < 8 && player.ammo > 0) {
            player.ammo == 0;
          }
        }
      } else {
        if (rocketType == 1) {
          if (player.rocketAmmo < 2 && player.rocketAmmo > 0) {
            player.rocketAmmo == 0;
          }
        } else {
          if (player.rocketAmmo < 3 && player.rocketAmmo > 0) {
            player.rocketAmmo == 0;
          }
        }
      }
    }
  }
}


void keyReleased() {
  if (play == true) {
    if (key == 'w' || key == 'W') player.movingForward = false;
    if (key == 's' || key == 'S') player.movingBackward = false;
    if (keyCode == 38) player.movingForward = false;
    if (keyCode == 40) player.movingBackward = false;

    if (legacyMovement == true) {
      if (key == 'a' || key == 'A') player.movingLeft = false;
      if (key == 'd' || key == 'D') player.movingRight = false;
      if (keyCode == 37) player.movingLeft = false;
      if (keyCode == 39) player.movingRight = false;
    } else {
      if (key == 'a' || key == 'A') player.turningLeft = false;
      if (key == 'd' || key == 'D') player.turningRight = false;
      if (keyCode == 37) player.turningLeft = false;
      if (keyCode == 39) player.turningRight = false;
    }
  }
}

void infoPanel() {
  textAlign(CENTER, CENTER);
  rectMode(CENTER);
  stroke(10);
  strokeWeight(2);
  fill(100, 100);
  rect(75, 892, 137, 52, 10);

  fill(255);
  textSize(25);
  text("Health: " + player.health, 75, 880);
  if (player.shootType == 1) {
    if (player.ammo > 0) {
      text("Ammo: " + player.ammo, 65, 900);
    } else {
      text("Reloading...", 72, 900);
    }
  } else {
    if (player.rocketAmmo > 0) {
      text("Rockets: " + player.rocketAmmo, 65, 900);
    } else {
      text("Reloading...", 72, 900);
    }
  }
}

void startScreen() {
  background(0);
  menuScreen = 1;
  fill(50);
  rect(630, 715, 280, 195, 10);

  fill(100);
  //Screens buttons
  rect(20, 768, 140, 43, 5);
  rect(20, 817, 148, 40, 5);
  rect(20, 863, 125, 40, 5);

  //Bullet buttons
  rect(645, 753, 75, 25, 5);
  rect(735, 753, 75, 25, 5);

  //Rocket buttons
  rect(645, 805, 75, 25, 5);
  rect(735, 805, 75, 25, 5);

  //Armor buttons
  rect(645, 860, 75, 40, 5);
  rect(735, 860, 75, 40, 5);
  rect(825, 860, 75, 40, 5);

  //Map buttons
  //image(plazaIcon, 0, 0);
  //image(city1Icon, 0, 0);
  //image(city2Icon, 0, 0);

  fill(255);
  textSize(100);
  text("Tank Game", 85, 105);

  textSize(40);
  text("Press ENTER to begin", 205, 145);
  text("Settings", 21, 800);
  text("Controls", 21, 850);
  text("Credits", 21, 896);
  text("Tank Specs", 680, 700);
  text("Maps:", 70, 200);

  textSize(25);
  text("Bullet Type:", 640, 745);
  text("Rocket Type:", 640, 800);
  text("Armor Type:", 640, 855);

  textSize(20);
  if (bulletType == 1) {
    text("Default Bullets", 770, 745);
  } else if (bulletType == 2) {
    text("Armor Piercing", 770, 745);
  }

  if (rocketType == 1) {
    text("Default Rockets", 780, 800);
  } else if (rocketType == 2) {
    text("Laser Guided", 780, 800);
  }

  if (armorType == 1) {
    text("Default Armor", 775, 855);
  } else if (armorType == 2) {
    text("Reactive Armor", 775, 855);
  } else if (armorType == 3) {
    text("Heavy Armor", 775, 855);
  }

  textSize(18);
  if (mouseX > 645 && mouseX < 720 && mouseY > 753 && mouseY < 778) {
    text("Light all purpose explosive rounds. Carries more shots per \nload and shoots faster.", 180, 830);
  }
  if (mouseX > 735 && mouseX < 810 && mouseY > 753 && mouseY < 778) {
    text("Heavier rounds specifically for vehicle armor. Carries less \nshots and shoots slower.", 180, 830);
  }

  if (mouseX > 645 && mouseX < 720 && mouseY > 805 && mouseY < 830) {
    text("Fast unguided rockets with high explosive power. \nCarry 2 rockets total.", 180, 830);
  }
  if (mouseX > 735 && mouseX < 810 && mouseY > 805 && mouseY < 830) {
    text("Slower crosshair guided rockets with less explosive power. \nCarry more rockets than standard rockets but slower \nreload.", 180, 830);
  }

  if (mouseX > 645 && mouseX < 720 && mouseY > 860 && mouseY < 900) {
    text("Standard issue armor plating with decent stopping power and \ndecent speed.", 180, 830);
  }
  if (mouseX > 735 && mouseX < 810 && mouseY > 860 && mouseY < 900) {
    text("Advanced light weight armor plating that stops projectiles \nby creating a small explosion on impact. Plating \nwears out overtime.", 180, 830);
  }
  if (mouseX > 825 && mouseX < 900 && mouseY > 860 && mouseY < 900) {
    text("Offers greater health and more stopping power. \nSlower acceleration and turning.", 180, 830);
  }

  if (bulletType == 1) {
    noTint();
    image(defaultBullet, 655, 757);
    tint(255, 140);
    image(armorBullet, 745, 759);
  } else {
    tint(255, 140);
    image(defaultBullet, 655, 757);
    noTint();
    image(armorBullet, 745, 759);
  }
  noTint();

  //if (rocketType == 1) {
  //  noTint();
  //  image(defaultRocket, 655, 810);
  //  tint(255, 127);
  //  image(guidedRocket, 745, 810);
  //} else {
  //  tint(255, 127);
  //  image(defaultRocket, 655, 810);
  //  noTint();
  //  image(guidedRocket, 745, 810);
  //}
  //noTint();

  //if (armorType == 1) {
  //  noTint();
  //  image(defaultArmor, 655, 810);
  //  tint(255, 127);
  //  image(reactiveArmor, 745, 810);
  //  tint(255, 127);
  //  image(heavyArmor, 745, 810);
  //} else if (armorType == 2) {
  //  tint(255, 127);
  //  image(defaultArmor, 655, 810);
  //  noTint();
  //  image(reactiveArmor, 745, 810);
  //  tint(255, 127);
  //  image(heavyArmor, 745, 810);
  //} else if (armorType == 3) {
  //  tint(255, 127);
  //  image(defaultArmor, 655, 810);
  //  tint(255, 127);
  //  image(reactiveArmor, 745, 810);
  //  noTint();
  //  image(heavyArmor, 745, 810);
  //}
  //noTint();
}

void settingsScreen() {
  menuScreen = 2;
  fill(100);
  rect(200, 233, 280, 40, 5);
  rect(200, 285, 135, 40, 5);
  rect(200, 335, 105, 40, 5);

  fill(255);
  textSize(85);
  text("Settings", 100, 170);

  textSize(25);
  text("Press E to go back", 150, 215);

  textSize(35);
  text("Legacy movement", 205, 263);
  text("Particles", 205, 315);
  text("Sound", 205, 365);

  textSize(30);
  if (legacyMovement == true) {
    text("On", 490, 263);
  } else {
    text("Off", 490, 263);
  }

  if (particles == true) {
    text("On", 350, 315);
  } else {
    text("Off", 350, 315);
  }

  if (sound == true) {
    text("On", 320, 365);
  } else {
    text("Off", 320, 365);
  }

  textSize(20);
  if (mouseX > 200 && mouseX < 480 && mouseY > 233 && mouseY < 273) {
    text("Legacy movement is a simpler version of movement.\nThis movement was used for the prototype of this game.\nApplies to enemy's movement too", 430, 720);
  }

  if (mouseX > 200 && mouseX < 385 && mouseY > 285 && mouseY < 325) {
    text("Enable or disable every in game particle effect", 430, 720);
  }

  if (mouseX > 200 && mouseX < 305 && mouseY > 335 && mouseY < 375) {
    text("Enable or disable every in game sound", 430, 720);
  }
}

void controlsScreen() {
  menuScreen = 3;
  fill(255);
  textSize(85);
  text("Controls", 100, 170);

  textSize(35);
  text("-WASD or arrow keys for movement", 220, 270);
  text("-1 to switch to bullets", 220, 320);
  text("-2 to switch to rockets", 220, 370);
  text("-Left Click to shoot", 220, 420);
  text("-Scroll to switch ammo type", 220, 470);
  text("-Press P to pause the game", 220, 520);
  text("-Press R to reload", 220, 570);

  textSize(25);
  text("Press E to go back", 150, 215);
}

void gameOver() {
  if (player.health < 1) {
    textAlign(CENTER, CENTER);
    fill(0, 190);
    rect(0, 0, 1200, 1200);

    fill(255);
    textSize(25);
    text("Game Over! Your tank was destroyed.", 200, 400);
    text("Rerun the game to restart", 255, 430);
    noLoop();
  }
}

void creditsScreen() {
  menuScreen = 4;
  fill(255);
  textSize(85);
  text("Credits", 100, 170);

  textSize(50);
  text("Creator", 200, 250);
  text("Inspiration", 200, 350);
  text("My Socials", 200, 455);

  textSize(35);
  text("-Complexity", 260, 295);
  text("-Battlefield Series (Primarly BF6)", 260, 400);
  text("YouTube - Complexity_628", 260, 510);
  text("Twitter - Complexity_ (Or @P0tat0pratguy)", 260, 560);
  text("Instagram - ", 260, 610);

  textSize(25);
  text("Press E to go back", 150, 205);
}

void pause() {
  if (play == true && player.health > 0) {
    if (pause == false) {
      pause = true;
      noLoop();
      textAlign(CENTER, CENTER);

      fill(0, 190);
      rect(400, 400, 1200, 1200);

      fill(255);
      textSize(60);
      text("Paused", 300, 400);

      textSize(70);
      text("Controls", 50, 500);

      textSize(25);
      text("Press 'P' to unpause", 355, 450);
      text("-WASD or arrow keys for movement", 100, 540);
      text("-1 to switch to bullets", 100, 580);
      text("-2 to switch to rockets", 100, 620);
      text("-Left Click to shoot", 100, 660);
      text("-Scroll to switch ammo type", 100, 700);
      text("-Press P to pause the game", 100, 740);
      text("-Press R to reload", 100, 780);

      cursor();
    } else {
      pause = false;
      loop();
      noCursor();
    }
  }
}
