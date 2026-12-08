//seperates screen into three sections
int campusScale = 580;
int streetScale = 880;
int gymScale = 1200;

//changes in circle sizes
int sizeChange = 10000;
float breakSize = 30;

//Sets the last time my mouse was in each zone
int hoverStartC = -10000;
int hoverStartS = -10000;
int hoverStartG = -10000;


Table table;
ArrayList<Dot> dots = new ArrayList<Dot>();


void setup(){
  size(1200, 600);
  
  table = loadTable("Dear Data Football clothing Final.csv", "header");
  
  //this counts how many circles go into each section
  int[][] total = new int[3][3];
  for (TableRow row : table.rows()) {
    String where = row.getString("Where").trim();
    String result = row.getString("Latest Game").trim();
   
    
    int place = 0;
    if (where.equals("Street")) place = 1;
    if (where.equals("Gym")) place = 2;
    
    int r = 1;
    if (result.equals("Won")) r = 0;
    if (result.equals("Lost")) r = 2;
    
    total[place][r]++;
  }
    
    
  
  // this places the circles
  int[][] counts = new int[3][3];
  
  for (TableRow row : table.rows()) {
    String where = row.getString("Where").trim();
    String result = row.getString("Latest Game").trim();
    String colour = row.getString("Colour").trim();
    String mood = row.getString("Mood").trim();
    String team = row.getString("Team").trim();
    
    //this finds the section and the left and right edges
    int place = 0;
    float left = 0;
    float right = campusScale;
    if (where.equals("Street")) {
      place = 1;
      left = campusScale;
      right = streetScale;
    }
    if (where.equals("Gym")) {
      place = 2;
      left = streetScale;
      right = gymScale;
    }
    
    int r = 1;
    if (result.equals("Won")) r = 0;
    if (result.equals("Lost")) r = 2;
    
    //mapps the circles horizontal position
    float margin = 20;
    float spacing = 60;
    int perRow = floor((right - left - 2 * margin)/spacing);
    float cellW = (right - left - 2 * margin)/perRow;
    int n = counts[place][r];
    counts[place][r]++;
    
    float x = left + margin + ((n % perRow) + 0.5) * cellW;
    int rowNum = n/perRow;
    
    
    //this determines how many rows each section will have and how far apart the circles need to be
    int rowsNeeded = ceil(total[place][r] / (float) perRow);
    float[] maxSpan = {150, 50, 150};  //this allows room for won, lost and draw
    float vSpace = spacing;
    if (rowsNeeded > 1) {
      vSpace = min(spacing, maxSpan[r] / (rowsNeeded - 1));
    }
      
    
    //mapps the circles vertical position
    float y;
    if (r == 0) {
      y = 100 + rowNum * vSpace;
    } else if (r == 1) {
      y = height/2 + rowNum * vSpace;
    } else {
      y = height - 60 - rowNum * vSpace;
    }
    
    //calls the class, makes a circle for this row and adds it to the list
    dots.add(new Dot(x, y, colour, mood, team, result));
  }
}


void draw(){
  
  //Setting the background and the specifics in the outline of the shapes
  background(255);
  stroke(0);
  strokeWeight(2);
  
  
  //if statements for the brightness of the background to last 5 seconds when moved away from (CAMPUS)
  if (mouseX > 0 && mouseX < campusScale) {
  
  //Brightness of Campus background.
  hoverStartC = millis();
  }
  if (millis() - hoverStartC < 5000) {
    fill(156);
    rect(0,0,campusScale,600);
  }
  
  
  //if statements for the brightness of the background to last 5 seconds when moved away (STREET)
  if (mouseX > campusScale && mouseX < streetScale) {
  
  //Brightness of Street background.
  hoverStartS = millis();
  }
  if (millis() - hoverStartS < 5000) {
  fill(115);
  rect(campusScale,0,streetScale - campusScale,600);
  }
  
  
  //if statements for the brightness of the background to last 5 seconds when moved away (GYM)
  if (mouseX > streetScale && mouseX < gymScale) {
  
  //Brightness of Gym background
  hoverStartG = millis();
  }
  if (millis() - hoverStartG < 5000) {
  fill(118);
  rect(streetScale,0,gymScale - streetScale,600);
  }
  
  
  //the lines sepearting the three sections
  line(campusScale,0,campusScale,600);
  line(streetScale,0,streetScale,600);
  
  
  //the text/heading
  fill(0);
  textSize(25);
  textAlign(CENTER);
  text("Campus", campusScale/2, 40);
  text("Street", ((streetScale - campusScale)/2) + (campusScale), 40);
  text("Gym", ((gymScale - streetScale)/2) + (streetScale), 40);
  
  //outline for the circles
  stroke(128);
  strokeWeight(1.5);
  
  //draws all the circles and remembers which one the mouse is over
  Dot hovered = null;
  for (Dot d: dots) {
    d.display();
    if (d.isOver()) {
      hovered = d;
    }
  }
  
  //shows the label of the circle
  if (hovered != null) {
    drawLabel(hovered);
  }
}

  //turns the mood into the circle size
  float moodSize(String mood) {
    if (mood.equals("Excited")) return 48;
    if (mood.equals("Happy")) return 40;
    if (mood.equals("Calm")) return 30;
    if (mood.equals("Tired")) return 20;
    return 30;
  }
  
  //creates the colour for the circle depending on what colour is on the spreadsheet
  color colourFromName(String name) {
    if (name.equals("Red")) return color(220, 50, 47);
    if (name.equals("Dark Blue")) return color(0, 10, 250);
    if (name.equals("Light Blue")) return color(0, 173, 250);
    if (name.equals("White")) return color(225);
    if (name.equals("Black")) return color(30);
    if (name.equals("Green")) return color(0, 130, 0);
    if (name.equals("Yellow")) return color(240, 240, 0);
    if (name.equals("Orange")) return color(240, 130, 5);
    if (name.equals("Pink")) return color(247, 2, 162);
    if (name.equals("Brown")) return color(80, 68, 53);
    if (name.equals("Grey")) return color(125);
    return color(150);
  }
  
  //draws the information on the label next to the mouse
  void drawLabel(Dot d) {
    String label = d.team + " | " + d.result + " | " + d.mood;
    
    textSize(16);
    textAlign(LEFT, CENTER);
    
    //label size
    float w = textWidth(label) + 20;
    float h = 30;
    
    //information on label put to the right of the cursor
    float tx = mouseX + 20;
    float ty = mouseY - h /2;
    
    //puts it on the left when there is no room on the right
    if (tx + w > width - 5) {
      tx = mouseX - 20 - w;
    }
    
    //stops the label from going off the top or bottom of the sketch
    ty = constrain(ty, 5, height - h - 5);
    
    //colour/outline of label
    noStroke();
    fill(44, 44, 42);
    rect(tx, ty, w, h, 5);
    
    //colour of text in the label
    fill(255);
    text(label, tx + 10, ty + h / 2);
  }
