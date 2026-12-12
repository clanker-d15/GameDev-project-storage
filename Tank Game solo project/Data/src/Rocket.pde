class Rocket {
  int rocketCount;
  float x, y, speed, angle, rocketDamage, turnSpeed;
  PImage normalRocket, guidedRocket;

  Rocket(float x, float y) {
    this.x = x;
    this.y = y;
    angle = player.turretAngle;
    turnSpeed = 0.025;
    if (rocketType == 1) {
      rocketDamage = 250;
      speed = 20;
    } else if (rocketType == 2) {
      rocketDamage = 200;
      speed = 16;
    }
    normalRocket = loadImage("DefaultRocket.png");
    guidedRocket = loadImage("GuidedRocket.png");
    normalRocket.resize(30, 10);
    guidedRocket.resize(30, 10);
  }

  void update() {
    if (rocketType == 1) {
      x += cos(angle + HALF_PI) * speed;
      y += sin(angle + HALF_PI) * speed;
    }
    if (rocketType == 2) {
      float targetAngle = atan2(mouseY - y, mouseX - x) - HALF_PI;
      float diff = targetAngle - angle;

      while (diff > PI)  diff -= TWO_PI;
      while (diff < -PI) diff += TWO_PI;
      angle += constrain(diff, -turnSpeed, turnSpeed);

      x += cos(angle + HALF_PI) * speed;
      y += sin(angle + HALF_PI) * speed;
    }
  }

  void display() {
    noTint();
    fill(#F0A327);
    noStroke();
    imageMode(CENTER);
    pushMatrix();
    translate(x, y);
    rotate(angle - HALF_PI);
    if (rocketType == 1) {
      image(normalRocket, 0, 0);
    } else {
      image(guidedRocket, 0, 0);
    }
    popMatrix();
  }

  boolean isOffScreen() {
    return (x < -10 || x > width + 10 || y < -10 || y > height + 10);
  }

  boolean isHit(Tank t) {
    float d = dist(x, y, t.x, t.y);
    if (d < 40) {
      t.health -= rocketDamage;
      return true;
    }
    return false;
  }

  boolean isHit(HeavyEnemy het) {
    float d = dist(x, y, het.x, het.y);
    if (d < 40) {
      het.health -= rocketDamage;
      return true;
    }
    return false;
  }
}
