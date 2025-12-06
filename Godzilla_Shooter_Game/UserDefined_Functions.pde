
//User-Defined functions that draws the city silouhette
void drawCity() {
  fill(0);
  quad(0, 220, 0, 400, 50, 400, 50, 220);
  fill(0);
  quad(50, 280, 50, 400, 70, 400, 70, 280);
  fill(0);
  quad(70, 260, 70, 400, 110, 400, 110, 260);
  fill(0);
  quad(110, 240, 110, 400, 140, 400, 140, 240);
  fill(0);
  quad(140, 260, 140, 400, 150, 400, 150, 260);
  fill(0);
  quad(150, 220, 150, 400, 190, 400, 190, 220);
  fill(0);
  quad(170, 180, 170, 400, 180, 400, 180, 180);
  fill(0);
  quad(190, 270, 190, 400, 210, 400, 210, 270);
  fill(0);
  quad(210, 210, 210, 400, 250, 400, 250, 210);
  fill(0);
  quad(250, 220, 250, 400, 280, 400, 280, 220);
  fill(0);
  quad(280, 250, 280, 400, 290, 400, 290, 250);
  fill(0);
  quad(290, 240, 290, 400, 320, 400, 320, 240);
  fill(0);
  quad(320, 280, 320, 400, 340, 400, 340, 280);
  fill(0);
  quad(340, 220, 340, 400, 380, 400, 380, 220);
  fill(0);
  quad(380, 200, 380, 400, 400, 400, 400, 200);
}

//User-defined function that draws the big gun
void drawGun() {
  fill(150);
  quad(90, 400, 110, 380, 290, 380, 310, 400);
  fill(190);
  quad(120, 400, 140, 360, 260, 360, 280, 400);
  fill(150);
  quad(170, 360, 190, 290, 210, 290, 230, 360);
  fill(150);
  ellipse(200, 292, 20, 20);
  fill(120);
  quad(180, 360, 192, 300, 208, 300, 220, 360);
  fill(120);
  ellipse(200, 300, 15, 20);
  fill(150);
  quad(130, 400, 140, 380, 260, 380, 270, 400);
}

//User-Defined function that draws the target cursor
void drawCursor() {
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
