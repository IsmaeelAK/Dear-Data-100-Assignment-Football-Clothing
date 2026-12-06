class Dot {
  float x, y;
  color c;
  float moodDiameter;
  float diameter;
  String team, result, mood;
  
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
    
    
  void display() {
    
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
  
  boolean isOver() {
    return dist(mouseX, mouseY, x, y) < diameter / 2;
  }
}
