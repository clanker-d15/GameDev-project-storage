class Rocket {
  int rocketCount;
  float x, y, w, h, speed, angle, rocketDamage, turnSpeed;
  PImage rocket;

  Rocket(float x, float y) {
    this.x = x;
    this.y = y;
    w = 7;
    h = 20;
    angle = player.turretAngle;
    turnSpeed = 0.1;
    if (rocketType == 1) {
      rocketDamage = 250;
      speed = 21;
    } else if (rocketType == 2) {
      rocketDamage = 200;
      speed = 18;
    }
    rocket = loadImage("DefaultRocket.png");
    rocket.resize(30,10);
  }

  void update() {
    if (player.rocketType == 1) {
      x += cos(angle + HALF_PI) * speed;
      y += sin(angle + HALF_PI) * speed;
    }
    if (player.rocketType == 2) {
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
    fill(#F0A327);
    noStroke();
    imageMode(CENTER);
    pushMatrix();
    translate(x, y);
    rotate(angle - HALF_PI);
    image(rocket, 0, 0);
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
