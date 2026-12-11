enum State {
  BROKEN, UNBROKEN
}

class Barrier {
  int x, y, w, h, wallType, health;
  PImage thinWall, basicWall, toughWall, invincibleWall;
  State currentState;

  Barrier() {
    x = int(random(75, 825));
    y = int(random(75, 825));
    w = int(random(5, 30));
    h = int(random(45, 125));

    wallType = int(random(1, 5));
    currentState = State.UNBROKEN;

    if (wallType == 1) {
      health = 100;
    } else if (wallType == 2) {
      health = 250;
    } else if (wallType == 3) {
      health = 600;
    } else if (wallType == 4) {
      health = 2147483646;
    }

    // thinWall = loadImage("thin.png");
    // basicWall = loadImage("basic.png");
    // toughWall = loadImage("tough.png");
    // invincibleWall = loadImage("invincible.png");
  }

  void display() {
    if (currentState == State.BROKEN) {
      return; 
    }

    if (wallType == 1) {
      fill(200, 200, 200); // Light gray (Thin)
      // image(thinWall, x, y, w, h);
    } else if (wallType == 2) {
      fill(139, 69, 19);   // Brown (Basic)
      // image(basicWall, x, y, w, h);
    } else if (wallType == 3) {
      fill(70, 70, 90);    // Dark slate (Tough)
      // image(toughWall, x, y, w, h);
    } else if (wallType == 4) {
      fill(255, 215, 0);   // Gold (Invincible)
      // image(invincibleWall, x, y, w, h);
    }
    
    rect(x, y, w, h);
  }

  void update() {
    if (health <= 0) {
      currentState = State.BROKEN;
    }
  }

  void takeDamage(int damage) {
    if (wallType != 4 && currentState == State.UNBROKEN) {
      health -= damage;
    }
  }

  boolean checkCollision(float otherX, float otherY, float otherW, float otherH) {
    if (currentState == State.BROKEN) {
      return false; // Broken walls can't be collided with
    }
    return (x < otherX + otherW &&
            x + w > otherX &&
            y < otherY + otherH &&
            y + h > otherY);
  }
}
