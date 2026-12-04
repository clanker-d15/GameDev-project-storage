class Tank {
  // Member Variables
  int health, speed, maxSpeed, healDelay, ammo, BulletReloadTime, RocketReloadTime, rocketAmmo, shootType, shootDelay;

  float x, y, vx, vy, angle, turretAngle, rotationSpeed, armorProtection, accel, friction;

  PImage base, turret;

  boolean movingForward = false;
  boolean movingBackward = false;
  boolean movingLeft = false;
  boolean movingRight = false;
  boolean turningLeft = false;
  boolean turningRight = false;

  // Fix the rocket so it comes out of the tank turret's rocket launcher
  // Remake the crosshair and ingame UI
  // Make the laser guided rockets work
  // Make the enemy work

  Tank() {
    x = width/2;
    y = 850;
    vx = 0;
    vy = 0;
    rotationSpeed = 0.03;
    angle = -HALF_PI;
    healDelay = 450;
    turretAngle = HALF_PI;
    shootType = 1;
    speed = 0;

    if (bulletType == 1) {
      ammo = 12;
      shootDelay = 20;
      BulletReloadTime = 200;
    } else if (bulletType == 2) {
      ammo = 8;
      shootDelay = 40;
      BulletReloadTime = 275;
    }

    if (rocketType == 1) {
      rocketAmmo = 2;
      RocketReloadTime = 475;
    } else if (rocketType == 2) {
      rocketAmmo = 3;
      RocketReloadTime = 525;
    }

    if (armorType == 1) {
      health = 1200;
      maxSpeed = 3;
      armorProtection = 0.9;
      accel = 0.4;
      friction = 0.93;
    } else if (armorType == 2) {
      health = 925;
      maxSpeed = 4;
      armorProtection = 0;
      accel = 0.5;
      friction = 0.91;
    } else if (armorType == 3) {
      health = 1750;
      maxSpeed = 2;
      armorProtection = 0.5;
      accel = 0.35;
      friction = 0.96;
    }

    base = loadImage("TankBase.png");
    turret = loadImage("TankTurret.png");
  }

  void display() {
    imageMode(CENTER);
    noCursor();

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
  }

  void update() {
    if (health < 0) {
      health = 0;
    }

    if (armorType == 1) {
      if (health < 1200) {
        healDelay = 450;
        healDelay--;
      }
    } else if (armorType == 2) {
      if (health < 925) {
        healDelay = 450;
        healDelay--;
      }
    } else if (armorType == 3) {
      if (health < 1750) {
        healDelay = 450;
        healDelay--;
      }
    }

    if (healDelay < 1) {
      healDelay = 0;
    }

    if (health > 0) {
      if (armorType == 1) {
        if (health > 1200) {
          health = 1200;
        }
      } 
      if (armorType == 2) {
        if (health > 925) {
          health = 925;
        }
      }
      if (armorType == 3) {
        if (health > 1750) {
          health = 1750;
        }
      }

      if (movingForward || movingBackward || movingLeft || movingRight == true) {
        // move.play();
      } else {
        // idle.play();
      }

      if (legacyMovement == true) {
        if (movingForward) {
          y -= maxSpeed;
          angle = -HALF_PI;
        }
        if (movingBackward) {
          y += maxSpeed;
          angle = HALF_PI;
        }
        if (movingLeft) {
          x -= maxSpeed;
          angle = PI;
        }
        if (movingRight) {
          x += maxSpeed;
          angle = 0;
        }

        if (movingForward == true && movingRight == true) {
          angle = -HALF_PI/2;
          maxSpeed /= 2;
        }
        if (movingForward == true && movingLeft == true) {
          angle = -10200;
          maxSpeed /= 2;
        }
        if (movingBackward == true && movingRight == true) {
          angle = HALF_PI/2;
          maxSpeed /= 2;
        }
        if (movingBackward == true && movingLeft == true) {
          angle = 10200;
          maxSpeed /= 2;
        }

        if (movingForward == true && movingRight == true && movingLeft == true) {
          angle = -HALF_PI;
        }
        if (movingBackward == true && movingRight == true && movingLeft == true) {
          angle = HALF_PI;
        }

        if (movingBackward == true && movingLeft == true && movingForward == true && movingRight == true) {
          maxSpeed = 0;
        } else {
          maxSpeed = 3;
        }
      } else {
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

      if (ammo == 0) {
        BulletReloadTime--;
      }

      if (rocketAmmo == 0) {
        RocketReloadTime--;
      }

      if (BulletReloadTime < 0) {
        if (bulletType == 1) {
          BulletReloadTime = 200;
          ammo = 12;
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
  }

  void shoot() {
    if (shootType == 1) {
      if (ammo > 0) {
        ammo--;
      } else {
        ammo = 0;
      }
    }
    if (shootType == 2) {
      if (rocketAmmo > 0) {
        rocketAmmo--;
      } else {
        rocketAmmo = 0;
      }
    }
  }

  boolean isHit() {
    return true;
  }

  boolean Collision() {
    return true;
  }
}
