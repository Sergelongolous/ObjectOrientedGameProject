
ArrayList<sparks> Sparks;
float healthY;
PImage bigG;
bigG g;
boolean gameState = true;

clouds[] Cloud = new clouds[80];

void setup() {
  size(400, 400);
  noStroke();
  noCursor();
  g = new bigG();
  bigG = loadImage("Godzilla_Pose_One.png");
  Sparks = new ArrayList<sparks>();

  for (int i = 0; i < Cloud.length; i++) {
    Cloud[i] = new clouds();
  }

  healthY = 55;
}

void draw() {
  if (gameState == true) {
    fill(49, 34, 77);
    quad(0, 0, 0, 400, 400, 400, 400, 0);

    //calls the png for bigG
    g.move();
    g.display();

    //calls for the city to be drawn
    drawCity();

    //calls for the Sparks class
    for (sparks s : Sparks) {
      s.move();
      s.display();
    }

    //conditional code that flashes a "light" when you click the mouse
    //connected to the gun's "shooting"
    if (mousePressed) {
      fill(255, 192, 64, 100);
      ellipse(200, 292, 70, 70);
      fill(255, 210, 118, 150);
      ellipse(200, 292, 50, 50);
      fill(255, 242, 216, 200);
      ellipse(200, 292, 30, 30);
    }

    //calls for the gun to be drawn
    drawGun();

    //calls for the cloud class to move and show

    for (int i = 0; i < Cloud.length; i++) {
      Cloud[i].move();
      Cloud[i].display();
    }

    //drawing for the target cursor
    drawCursor();

    //health bar outline and emptyness
    fill(190);
    quad(350, 50, 350, 350, 380, 350, 380, 50);
    fill(0);
    rect(355, 55, 20, 290);

    //actual health bar
    fill(255, 0, 0);
    rect(355, healthY, 20, 290);

    //blocker that makes the health bar look actually good
    fill(190);
    quad(350, 345, 350, 400, 380, 400, 380, 345);
    fill(0);
    quad(350, 350, 350, 400, 380, 400, 380, 350);

    //text that tells you what to do
    fill(255);
    textSize(20);
    text("Shoot Down Godzilla to Win the Game!", width/20, height/18);
  }
  
  if (gameState == false) {
    //draws the win screen when you beat Godzilla
    background(36, 255, 45);
    fill(32, 227, 40);
    ellipse(200, 200, 550, 550);
    fill(27, 175, 32);
    ellipse(200, 200, 500, 500);
    fill(20, 134, 25);
    ellipse(200, 200, 450, 450);
    fill(15, 100, 38);
    ellipse(200, 200, 400, 400);
    fill(255);
    textSize(18);
    text("You Win! Double Press the Space Bar to Restart!", width/18.5, height/2);
  }
  
  //when health y-axis drops down to that point it triggers the win screen
  if (healthY == 350) {
    gameState = false;
  }
  
  //when you press the key, it resets your health, reating a loop of sorts
  if (gameState == false && keyPressed){
    healthY = 55;
  }
}

void mousePressed() {
  for (int i = 0; i < 20; i++) {
    Sparks.add(new sparks());
  }
}

void keyPressed() {
  if (gameState == false) {
    
    //now, when you press any key, it will take you back to the actual game
    gameState = true;
  }
}
