class Bullet {
  float x, y, w, h, speed, angle = player.turretAngle, bulletDamage;

  Bullet(float x, float y) {
    this.x = x;
    this.y = y;
    if (player.tankType == 1) {
      speed = 36;
      w = 2;
      h = 28;
      if (bulletType == 1) bulletDamage = 30;
      if (bulletType == 2) bulletDamage = 70;
    }
    if (player.tankType == 2) {
      speed = 44;
      w = 4;
      h = 32;
      if (bulletType == 1) bulletDamage = 220;
      if (bulletType == 2) bulletDamage = 355;
      //if (bulletType == 3) bulletDamage = 30;
    }
  }

  void update() {
    x += cos(angle + HALF_PI) * speed;
    y += sin(angle + HALF_PI) * speed;
  }

  void display() {
    fill(#F0A327);
    strokeWeight(0.5);
    rectMode(CENTER);
    pushMatrix();
    translate(x, y);
    rotate(angle + PI);
    rect(0, 0, w, h);
    popMatrix();
  }

  boolean isOffScreen() {
    return (x < -10 || x > width + 10 || y < -10 || y > height + 10);
  }

  boolean isHit(Tank t) {
    float d = dist(x, y, t.x, t.y);
    if (d < 40) {
      t.health -= bulletDamage * t.armorProtection;
      return true;
    }
    return false;
  }
  boolean isHit(Enemy et) {
    float d = dist(x, y, et.x, et.y);
    if (d < 40) {
      et.health -= bulletDamage;
      return true;
    }
    return false;
  }
}
