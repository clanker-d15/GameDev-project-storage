class Enemy {
  int x = width/6, y = 100, health = 1300, damage = 35, speed = 3, shootDelay = 55, BulletReloadTime = 190, ammo = 12, enemyType;
  float angle = HALF_PI, turretAngle = -HALF_PI, spotDistance = 550, stopDistance = 100;
  PImage base = loadImage("LightEnemyBase.png"), turret = loadImage("LightEnemyTurret.png");
  boolean movingForward = false, movingBackward = false, turningLeft = false, turningRight = false;

  Enemy(int x, int y) {
    if (player.tankType == 1) {
      enemyType = 1;
    } else {
      enemyType = 2;
    }
  }

  void display() {
    if (health > 0) {
      imageMode(CENTER);
      if (enemyType == 1) {
        pushMatrix();
        rotate(angle + HALF_PI);
        image(base, x, y);
        pushMatrix();
        float pivotOffsetX = -2;
        float pivotOffsety = 7;
        rotate(turretAngle - angle - HALF_PI);
        image(turret, pivotOffsetX, pivotOffsety);
        popMatrix();
        popMatrix();
      }
    }
  }

  void update() {
  }

  void shoot() {
    if (ammo > 1) {
      ammo--;
      println("Heavy enemy shot bullet | Heavy enemy ammo left: " + ammo);
    } else {
      println("Heavy enemy reloading...");
      ammo = 0;
    }
  }

  void wander() {
  }

  void chase() {
  }

  void fallBack() {
  }

  void deathAnim() {
  }

  boolean isHit() {
    return true;
  }
}
