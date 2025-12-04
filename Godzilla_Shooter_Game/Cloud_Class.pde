

//class for the clouds
class clouds {

  PVector location;
  PVector velocity;

  //clouds location will be randomized, maing it look more dynamic
  //clouds velocit will be slow on purpose
  clouds() {
    location = new PVector(random(-30, 430), random(-10, 35));
    velocity = new PVector(1, 0);
  }

  //adds movement fro each cloud from left to right
  //makes it so that each cloud jumps back to the start when it moves away from the screen
  void move() {
    location.add(velocity);

    if (location.x > 450) {
      location = new PVector(-50, random(-10, 35));
    }
  }

  void display() {
    noStroke();

    //3 ellipses stacked againts eachother, makes the cloud haev depth and dimension
    fill(128, 98, 180);
    ellipse(location.x, location.y, 100, 100);
    fill(86, 62, 126);
    ellipse(location.x, location.y-10, 105, 105);
    fill(54, 33, 90);
    ellipse(location.x, location.y-20, 110, 110);
  }
}
