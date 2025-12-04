

class sparks {
  PVector location;
  PVector velocity;
  PVector acceleration;

  sparks() {
    location = new PVector(200, 292);
    velocity = new PVector(random(-5, 5), random(-5, -2));
    acceleration = new PVector(0, 0.2);
  }

  void move() {
    location.add(velocity);
    velocity.add(acceleration);
  }

  void display() {
    noStroke();
    fill(255, 192, 64, 100);
    ellipse(location.x, location.y, 9, 9);
    fill(255, 210, 118, 150);
    ellipse(location.x, location.y, 6, 6);
    fill(155, 242, 216, 200);
    ellipse(location.x, location.y, 4, 4);
  }
}
