//creating a class for dot
class Dot {
  float x, y;
  color c;
  float moodDiameter;
  float diameter;
  String team, result, mood;
  
  //this is a consructor, runs once when a dot is made and stores its data
  Dot(float x, float y, String colourName, String mood, String team, String result) {
    this.x = x;
    this.y = y;
    this.c = colourFromName(colourName);
    this.moodDiameter = moodSize(mood);
    this.diameter = moodDiameter;
    this.mood = mood;
    this.team = team;
    this.result = result;
  }
    
  //draw the circle  
  void display() {
    
    //changes the circles sizes every 10 seconds
    float target;
    if ((millis() / sizeChange) % 2 == 0) {
      target = moodDiameter;
    } else {
      target = breakSize;
    }
    
    diameter = lerp(diameter, target, 0.08);
    
    fill(c);
    ellipse(x, y, diameter, diameter);
  }
  
  //show the label when mouse is hovered on circle
  boolean isOver() {
    return dist(mouseX, mouseY, x, y) < diameter / 2;
  }
}
