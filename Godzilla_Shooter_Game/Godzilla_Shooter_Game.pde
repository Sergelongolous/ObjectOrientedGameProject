
ArrayList<sparks> Sparks;

clouds[] Cloud = new clouds[80];

void setup() {
  size(400, 400);
  noStroke();
  noCursor();
  Sparks = new ArrayList<sparks>();

  for (int i = 0; i < Cloud.length; i++) {
    Cloud[i] = new clouds();
  }
}

void draw() {
  fill(49, 34, 77);
  quad(0, 0, 0, 400, 400, 400, 400, 0);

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
  noFill();
  stroke(255, 0, 0);
  strokeWeight(3);
  ellipse(mouseX, mouseY, 50, 50);
  
  beginShape();
  vertex(mouseX + 8, mouseY);
  vertex(mouseX - 8, mouseY);
  endShape();
  
  beginShape();
  vertex(mouseX, mouseY + 8);
  vertex(mouseX, mouseY - 8);
  endShape();
  
  beginShape();
  vertex(mouseX + 30, mouseY);
  vertex(mouseX + 20, mouseY);
  endShape();
  
  beginShape();
  vertex(mouseX - 30, mouseY);
  vertex(mouseX - 20, mouseY);
  endShape();
  
  beginShape();
  vertex(mouseX, mouseY + 30);
  vertex(mouseX, mouseY + 20);
  endShape();
  
  beginShape();
  vertex(mouseX, mouseY - 30);
  vertex(mouseX, mouseY - 20);
  endShape();
  
  noStroke();
}

void mousePressed() {
  for (int i = 0; i < 20; i++) {
    Sparks.add(new sparks());
  }
}
