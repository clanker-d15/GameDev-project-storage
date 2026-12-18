class Tank {
  int health, speed = 0, maxSpeed, ammo, BulletReloadTime, RocketReloadTime, rocketAmmo, shootType = 1, shootDelay, tankType = 1;
  float x = width/2, y = 850, vx = 0, vy = 0, angle = -HALF_PI, turretAngle = HALF_PI, rotationSpeed = 0.03, armorProtection, accel, friction;
  PImage base = loadImage("TankBase.png"), turret = loadImage("TankTurret.png");
  boolean movingForward = false, movingBackward = false, movingLeft = false, movingRight = false, turningLeft = false, turningRight = false;

  // Make the enemy work
  // Make the maps and make them work
  // Iron out any bugs
  // Remake tank cursor

  Tank() {
    smooth(3);
  }

  void display() {
    imageMode(CENTER);
    noCursor();
    if (tankType == 1) {
      pushMatrix();
      translate(x, y);
      rotate(angle - HALF_PI);
      image(base, 0, 0);
      pushMatrix();
      rotate(turretAngle - angle + HALF_PI);
      float pivotOffsetX = -2;
      float pivotOffsety = 7;
      image(turret, pivotOffsetX, pivotOffsety);
      popMatrix();
      popMatrix();
    } else {
      pushMatrix();
      translate(x, y);
      rotate(angle - HALF_PI);
      //image();
      pushMatrix();
      rotate(turretAngle - angle + HALF_PI);
      //image();
      popMatrix();
      popMatrix();
    }
  }

  void update() {
    if (health < 0) {
      health = 0;
    } else {
      if (tankType == 1) {
        if (armorType == 1) {
          if (health > 1200) health = 1200;
        } else if (armorType == 2) {
          if (health > 925) health = 925;
        } else if (armorType == 3) {
          if (health > 1750) health = 1750;
        }
      }
      if (movingForward || movingBackward || movingLeft || movingRight) {
        // move.play();
      } else {
        // idle.play();
      }
      if (movingForward) {
        vx += cos(angle) * accel;
        vy += sin(angle) * accel;
      }
      if (movingBackward) {
        vx -= cos(angle) * accel;
        vy -= sin(angle) * accel;
      }
      if (turningLeft) angle -= rotationSpeed;
      if (turningRight) angle += rotationSpeed;
      float currentSpeed = sqrt(vx * vx + vy * vy);
      if (currentSpeed > maxSpeed) {
        vx = (vx / currentSpeed) * maxSpeed;
        vy = (vy / currentSpeed) * maxSpeed;
      }
      x += vx;
      y += vy;
      vx *= friction;
      vy *= friction;
      if (x < 0 || x > width) vx = 0;
      if (y < 0 || y > height) vy = 0;
    }
    float targetAngle = atan2(mouseY - y, mouseX - x) - HALF_PI;
    float diff = targetAngle - turretAngle;
    while (diff < -PI) diff += TWO_PI;
    while (diff > PI) diff -= TWO_PI;
    turretAngle += diff * 0.25;

    x = constrain(x, 0, width);
    y = constrain(y, 0, height);

    if (ammo == 0) BulletReloadTime--;
    if (rocketAmmo == 0) RocketReloadTime--;
    if (BulletReloadTime < 0) {
      if (bulletType == 1) {
        if (tankType == 1) {
          BulletReloadTime = 200;
          ammo = 12;
        } else {
          BulletReloadTime = 200;
          ammo = 1;
        }
      } else {
        BulletReloadTime = 275;
        ammo = 8;
      }
    }
    if (RocketReloadTime < 0) {
      if (rocketType == 1) {
        RocketReloadTime = 475;
        rocketAmmo = 2;
      } else {
        RocketReloadTime = 525;
        rocketAmmo = 3;
      }
    }
  }

  void shoot() {
    if (shootType == 1) {
      if (ammo > 0) ammo--;
      if (ammo < 1) ammo = 0;
    } else {
      if (rocketAmmo > 0) rocketAmmo--;
      if (rocketAmmo < 1) rocketAmmo = 0;
    }
  }

  void applyLoadout() {
    if (tankType == 1) {
      if (bulletType == 1) {
        ammo = 12;
        BulletReloadTime = 200;
        shootDelay = 25;
      } else {
        ammo = 8;
        shootDelay = 40;
        BulletReloadTime = 275;
      }

      if (rocketType == 1) {
        rocketAmmo = 2;
        RocketReloadTime = 475;
      } else {
        rocketAmmo = 3;
        RocketReloadTime = 525;
      }

      if (armorType == 1) {
        health = 1200;
        maxSpeed = 4;
        armorProtection = 0.9;
        accel = 0.4;
        friction = 0.93;
      } else if (armorType == 2) {
        health = 925;
        maxSpeed = 5;
        armorProtection = 0;
        accel = 0.5;
        friction = 0.91;
      } else if (armorType == 3) {
        health = 1750;
        maxSpeed = 3;
        armorProtection = 0.5;
        accel = 0.35;
        friction = 0.96;
      }
    } else {
      //if (bulletType == 1) {
      //  ammo = 12;
      //  BulletReloadTime = 200;
      //  shootDelay = 25;
      //} else {
      //  ammo = 8;
      //  shootDelay = 40;
      //  BulletReloadTime = 275;
      //}

      //if (armorType == 1) {
      //  health = 1800;
      //  maxSpeed = 3;
      //  armorProtection = 0.9;
      //  accel = 0.4;
      //  friction = 0.93;
      //} else if (armorType == 2) {
      //  health = 1350;
      //  maxSpeed = 4;
      //  armorProtection = 0;
      //  accel = 0.5;
      //  friction = 0.91;
      //} else if (armorType == 3) {
      //  health = 2500;
      //  maxSpeed = 2;
      //  armorProtection = 0.5;
      //  accel = 0.35;
      //  friction = 0.96;
      //}
    }
  }
}
