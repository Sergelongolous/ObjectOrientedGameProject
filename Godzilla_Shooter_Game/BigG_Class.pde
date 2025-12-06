
class bigG {
  PImage bigG;
  PVector location;
  PVector velocity;
  
  bigG() {
    
    //this will be where the png will be placed in the frame
    location = new PVector(110, 400);
    
    //How the png will move up in terms of speed
    velocity = new PVector(0, -2);
    bigG = loadImage("Godzilla_Pose_One.png");
  }
  
  void move() {
    location.add(velocity);
    
    //conditional code that makes the png stop after reaching a point in the y-axis
    if (location.y <= 80) {
      velocity = new PVector(0, 0);
    }
    
    if (gameState == false && keyPressed) {
      location.y = 400;
    }
  }
  
  void display() {
    image(bigG, location.x, location.y);
    
    //conditional code that adds a hitbox to the ong that reacts to the health bar
    if(mouseX > location.x && mouseX < location.x+180 && mouseY > location.y && mouseY < location.y+243 && mousePressed == true) {
      healthY += 5;
    }
    
    if (gameState == false && keyPressed) {
      location.y = 400;
    }
  }
}
