class HeavyEnemy {
  int x, y, health, damage, speed, shootDelay, BulletReloadTime, ammo, regenTime;
  float angle, turretAngle, spotDistance, stopDistance;
  PImage base, turret;

  boolean movingForward = false;
  boolean movingBackward = false;
  boolean movingLeft = false;
  boolean movingRight = false;

  HeavyEnemy(int x, int y) {
    x = width/6;
    y = 100;
    health = 1300;
    damage = 30;
    spotDistance = 550;
    stopDistance = 75;
    speed = 3;
    angle = HALF_PI;
    turretAngle = -HALF_PI;
    ammo = 12;
    BulletReloadTime = 190;
    shootDelay = 60;

    base = loadImage("HeavyEnemyBase.png");
    turret = loadImage("HeavyEnemyTurret.png");
  }

  void display() {
    if (health > 0) {
      imageMode(CENTER);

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
