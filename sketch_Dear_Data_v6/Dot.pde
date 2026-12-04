class Dot {
  float x, y;
  color c;
  float moodDiameter;
  float diameter;
  
  Dot(float x, float y, String colourName, String mood) {
    this.x = x;
    this.y = y;
    this.c = colourFromName(colourName);
    this.moodDiameter = moodSize(mood);
    this.diameter = moodDiameter;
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
}
