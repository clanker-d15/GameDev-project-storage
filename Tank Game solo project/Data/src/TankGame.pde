Tank player;
Enemy enemy;
Heal healthPack;
Barrier mapBarriers;

import processing.sound.*;
//import processing.video.*;

//Movie defaultBulletSample, armorBulletSample, defaultRocketSample, guidedRocketSample, defaultArmorSample, reactiveArmorSample, heavyArmorSample;
SoundFile shoot1, shoot2, shoot3, idle, move;
PImage mouse, reloadMouse, defaultBulletIcon, armorBulletIcon, defaultRocketIcon, guidedRocketIcon, defaultArmorIcon, explosiveArmorIcon, heavyArmorIcon, plazaIcon, plaza, city1Icon, city1, city2Icon, city2;
int tankOffScreen, menuScreen = 1, bulletType = 1, rocketType = 1, armorType = 1, map = 1, rocketCount;
boolean play = false, pause = false, legacyMovement = false, particles = true, sound = true;

ArrayList<Heal> healPack = new ArrayList<Heal>();
ArrayList<Bullet> bullets = new ArrayList<Bullet>();
ArrayList<Rocket> rockets = new ArrayList<Rocket>();

void setup() {
  size(925, 925);
  player = new Tank();
  enemy = new Enemy(0, 0);
  healthPack = new Heal();
  mapBarriers = new Barrier();

  mouse = loadImage("crossHair.png");
  reloadMouse = loadImage("ReloadCrosshair.png");
  //plazaIcon = loadImage("");
  //plaza = loadImage("");
  //city1Icon = loadImage("");
  //city1 = loadImage("");
  //city2Icon = loadImage("");
  //city2 = loadImage("");
  defaultBulletIcon = loadImage("DefaultBulletIcon.png");
  armorBulletIcon = loadImage("ArmorPiercingIcon.png");
  defaultRocketIcon = loadImage("DefaultRocketIcon.png");
  guidedRocketIcon = loadImage("GuidedRocketIcon.png");
  defaultArmorIcon = loadImage("");
  explosiveArmorIcon = loadImage("");
  heavyArmorIcon = loadImage("");

  //shoot1 = new SoundFile(this, "");
  //shoot2 = new SoundFile(this, "");
  //shoot3 = new SoundFile(this, "");
  //idle = new SoundFile(this, "");
  //move = new SoundFile(this, "");

  //defaultBulletSample = new Movie(this, "");
  //armorBulletSample = new Movie(this, "");
  //defaultRocketSample = new Movie(this, "");
  //guidedRocketSample = new Movie(this, "");
  //defaultArmorSample = new Movie(this, "");
  //reactiveArmorSample = new Movie(this, "");
  //heavyArmorSample = new Movie(this, "");
}

void draw() {
  smooth(3);
  if (!play) {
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

  if (play) {
    noTint();
    noCursor();
    background(255);
    if (map == 1) {
      //image(plaza, 0, 0);
      //mapBarriers.map1();
    } else if (map == 2) {
      //image(city1, 0, 0);
      //mapBarriers.map2();
    } else if (map == 3) {
      //image(city2, 0, 0);
      //mapBarriers.map3();
    }

    // add enemies and health packs

    player.update();
    player.display();
    infoPanel();
    if (player.health < 1) {
      gameOver();
    }
    noTint();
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
    if (play) {
      if (!pause) {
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
        if (mouseX > 540 && mouseX < 630 && mouseY > 815 && mouseY < 895) {
          player.tankType = 2;
        }
        if (mouseX > 540 && mouseX < 630 && mouseY > 730 && mouseY < 810) {
          player.tankType = 1;
        }
      } else if (menuScreen == 2) {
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
  if (play) {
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
  if (!play) {
    if (menuScreen == 1) {
      if (key == ENTER) play = true;
    } else if (menuScreen != 1) {
      if (key == 'e' || key == 'E') menuScreen = 1;
    }
  }

  if (play) {
    if (key == 'w' || key == 'W' || keyCode == 38) player.movingForward = true;
    if (key == 's' || key == 'S' || keyCode == 40) player.movingBackward = true;
    if (legacyMovement) {
      if (key == 'a' || key == 'A' || keyCode == 37) player.movingLeft = true;
      if (key == 'd' || key == 'D' || keyCode == 39) player.movingRight = true;
    } else {
      if (key == 'a' || key == 'A' || keyCode == 37) player.turningLeft = true;
      if (key == 'd' || key == 'D' || keyCode == 39) player.turningRight = true;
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
            player.ammo = 0;
          }
        } else {
          if (player.ammo < 8 && player.ammo > 0) {
            player.ammo = 0;
          }
        }
      } else {
        if (rocketType == 1) {
          if (player.rocketAmmo < 2 && player.rocketAmmo > 0) {
            player.rocketAmmo = 0;
          }
        } else {
          if (player.rocketAmmo < 3 && player.rocketAmmo > 0) {
            player.rocketAmmo = 0;
          }
        }
      }
    }
    if (key == '1' && player.health == 0) {
      play = false;
    }
  }
}


void keyReleased() {
  if (play) {
    if (key == 'w' || key == 'W') player.movingForward = false;
    if (key == 's' || key == 'S') player.movingBackward = false;
    if (keyCode == 38) player.movingForward = false;
    if (keyCode == 40) player.movingBackward = false;
    if (legacyMovement) {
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
  imageMode(CENTER);
  stroke(127);
  strokeWeight(2);
  fill(100, 115);
  rect(90, 870, 165, 60, 1);
  fill(255);
  textSize(25);
  text("Health: " + player.health, 75, 860);
  if (player.shootType == 1) {
    if (player.ammo > 0) {
      text("Ammo: " + player.ammo, 65, 880);
    } else {
      text("Reloading...", 72, 880);
    }
    pushMatrix();
    if (player.ammo < 1) {
      tint(150);
    } else {
      noTint();
    }
    translate(160, 870);
    rotate(radians(90));
    if (bulletType == 1) {
      image(defaultBulletIcon, 0, 0);
    } else {
      image(armorBulletIcon, 0, 0);
    }
    popMatrix();
  } else {
    if (player.rocketAmmo > 0) {
      text("Rockets: " + player.rocketAmmo, 65, 880);
    } else {
      text("Reloading...", 72, 880);
    }
    pushMatrix();
    if (player.rocketAmmo < 1) {
      tint(150);
    } else {
      noTint();
    }
    translate(160, 870);
    rotate(radians(90));
    if (rocketType == 1) {
      image(defaultRocketIcon, 0, 0);
    } else {
      image(guidedRocketIcon, 0, 0);
    }
    popMatrix();
  }
}


void startScreen() {
  background(0);
  menuScreen = 1;

  if (player.tankType != 2) {
    fill(40);
  } else {
    fill(100);
  }
  rect(540, 815, 100, 80, 10);

  if (player.tankType != 1) {
    fill(40);
  } else {
    fill(100);
  }
  rect(540, 730, 100, 80, 10);

  fill(50);
  rect(630, 715, 280, 195, 10);
  fill(100);
  rect(20, 768, 140, 43, 5);
  rect(20, 817, 148, 40, 5);
  rect(20, 863, 125, 40, 5);

  if (bulletType != 1) {
    fill(65);
  } else {
    fill(100);
  }
  rect(645, 753, 75, 25, 5);

  if (bulletType != 2) {
    fill(65);
  } else {
    fill(100);
  }
  rect(735, 753, 75, 25, 5);

  if (rocketType != 1) {
    fill(65);
  } else {
    fill(100);
  }
  rect(645, 805, 75, 25, 5);

  if (rocketType != 2) {
    fill(65);
  } else {
    fill(100);
  }
  rect(735, 805, 75, 25, 5);

  if (armorType != 1) {
    fill(65);
  } else {
    fill(100);
  }
  rect(645, 860, 75, 40, 5);

  if (armorType != 2) {
    fill(65);
  } else {
    fill(100);
  }
  rect(735, 860, 75, 40, 5);

  if (armorType != 3) {
    fill(65);
  } else {
    fill(100);
  }
  rect(825, 860, 75, 40, 5);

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

  textSize(20);
  if (mouseX > 645 && mouseX < 720 && mouseY > 753 && mouseY < 778) {
    text("Damage: 30 \nAmmo: 12 \nExplosive", 180, 830);
  }
  if (mouseX > 735 && mouseX < 810 && mouseY > 753 && mouseY < 778) {
    text("Damage: 70 \nAmmo: 8 \nNon-Explosive", 180, 830);
  }
  if (mouseX > 645 && mouseX < 720 && mouseY > 805 && mouseY < 830) {
    text("Damage: 250 \nAmmo: 2 \nUnguided", 180, 830);
  }
  if (mouseX > 735 && mouseX < 810 && mouseY > 805 && mouseY < 830) {
    text("Damage: 200 \nAmmo: 3 \nCursor Guided", 180, 830);
  }
  if (mouseX > 645 && mouseX < 720 && mouseY > 860 && mouseY < 900) {
    text("Health: 1200 \nSpeed: 3 \nStandard Plating", 180, 830);
  }
  if (mouseX > 735 && mouseX < 810 && mouseY > 860 && mouseY < 900) {
    text("Health: 925 \nSpeed: 4 \nWears out overtime", 180, 830);
  }
  if (mouseX > 825 && mouseX < 900 && mouseY > 860 && mouseY < 900) {
    text("Health: 1750 \nSpeed: 2 \nSlower overall", 180, 830);
  }
  if (bulletType == 1) {
    noTint();
    image(defaultBulletIcon, 655, 757);
    tint(255, 120);
    image(armorBulletIcon, 745, 759);
  } else {
    tint(255, 120);
    image(defaultBulletIcon, 655, 757);
    noTint();
    image(armorBulletIcon, 745, 759);
  }
  noTint();

  if (rocketType == 1) {
    noTint();
    image(defaultRocketIcon, 662, 810);
    tint(255, 127);
    image(guidedRocketIcon, 750, 810);
  } else {
    tint(255, 127);
    image(defaultRocketIcon, 662, 810);
    noTint();
    image(guidedRocketIcon, 750, 810);
  }
  noTint();

  //if (armorType == 1) {
  //  noTint();
  //  image(defaultArmorIcon, 662, 810);
  //  tint(255, 127);
  //  image(reactiveArmorIcon, 750, 810);
  //  tint(255, 127);
  //  image(heavyArmorIcon, 750, 810);
  //} else if (armorType == 2) {
  // tint(255, 127);
  //  image(defaultArmorIcon, 662, 810);
  //  noTint();
  //  image(reactiveArmorIcon, 750, 810);
  //  tint(255, 127);
  //  image(heavyArmorIcon, 750, 810);
  //} else if (armorType == 3) {
  //  tint(255, 127);
  //  image(defaultArmorIcon, 662, 810);
  //  tint(255, 127);
  //  image(reactiveArmorIcon, 750, 810);
  //  noTint();
  //  image(heavyArmorIcon, 750, 810);
  //}
  //noTint();

  //if (map == 1) {
  //  noTint();
  //  image(plazaIcon, 200, 400);
  //  tint(255, 127);
  //  image(city1Icon, 400, 400);
  //  tint(255, 127);
  //  image(city2Icon, 600, 400);
  //} else if (map == 2) {
  // tint(255, 127);
  //  image(plazaIcon, 200, 400);
  //  noTint();
  //  image(city1Icon, 400, 400);
  //  tint(255, 127);
  //  image(city2Icon, 600, 400);
  //} else if (map == 3) {
  //  tint(255, 127);
  //  image(plazaIcon, 200, 400);
  //  tint(255, 127);
  //  image(city1Icon, 400, 400);
  //  noTint();
  //  image(city2Icon, 600, 400);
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
  if (legacyMovement) {
    text("On", 490, 263);
  } else {
    text("Off", 490, 263);
  }
  if (particles) {
    text("On", 350, 315);
  } else {
    text("Off", 350, 315);
  }
  if (sound) {
    text("On", 320, 365);
  } else {
    text("Off", 320, 365);
  }

  textSize(20);
  if (mouseX > 200 && mouseX < 480 && mouseY > 233 && mouseY < 273) {
    text("Movement used in early prototype builds", 430, 720);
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
  text("-WASD or arrow keys for movement \n-1 to switch to bullets \n-2 to switch to rockets \n-Left Click to shoot \n-Scroll to switch ammo type \n-Press P to pause or unpause the game \n-Press R to reload", 220, 270);

  textSize(25);
  text("Press E to go back", 150, 215);
}

void gameOver() {
  if (player.health < 1) {
    fill(0, 190);
    rect(500, 500, 1200, 1200);
    fill(255);
    textSize(90);
    text("Game Over", 200, 400);
    textSize(40);
    text("Your tank was destroyed", 260, 460);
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
  text("YouTube - Complexity_628 \nTwitter - Complexity_ \nInstagram - complexity_628", 260, 510);

  textSize(25);
  text("Press E to go back", 150, 205);
}

void pause() {
  if (play && player.health > 0) {
    if (!pause) {
      pause = true;
      noLoop();
      fill(0, 190);
      rect(400, 400, 1200, 1200);
      fill(255);
      textSize(90);
      text("Paused", 300, 370);

      textSize(70);
      text("Controls", 150, 570);

      textSize(25);
      text("Press 'P' to unpause", 380, 440);
      text("-WASD or arrow keys for movement \n-1 to switch to bullets \n-2 to switch to rockets \n-Left Click to shoot \n-Scroll to switch ammo type \n-Press P to pause or unpause the game \n-Press R to reload", 210, 640);
      cursor();
    } else {
      pause = false;
      loop();
      noCursor();
    }
  }
}
