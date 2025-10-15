ArrayList<ArrayList<PVector>> strokes;
ArrayList<PVector> currentStroke;

void setup() {
  size(700, 650);
  background(255,255,255);
  strokes = new ArrayList<ArrayList<PVector>>();
  noStroke();
  textSize(15);
}

void draw() {
  background(255,255,255);
  stroke(0,0,0);
  noFill();

  for (ArrayList<PVector> strokePts : strokes) {
    beginShape();//Start the line
    for (PVector p : strokePts) {
      vertex(p.x, p.y);
    }
    endShape();//end it
  }

  fill(0);
  text("Drag to draw | press 'S' to save | Press 'L' to load | Press 'R' to reset", 10, height - 20);
}

void mousePressed() {
  // New line
  currentStroke = new ArrayList<PVector>();
  strokes.add(currentStroke);
}

void mouseDragged() {
  // draw
  if (currentStroke != null) {
    currentStroke.add(new PVector(mouseX, mouseY));
  }
}

void keyPressed() {
  if (key == 's') saveCSV();
  else if (key == 'r') resetCanvas();
  else if (key == 'l') loadCSV();
}

void saveCSV() {
  PrintWriter output = createWriter("canvas_save.csv");
  output.println("stroke,x,y");
  int strokeIndex = 0;
  for (ArrayList<PVector> strokePts : strokes) {
    for (PVector p : strokePts) {
      output.println(strokeIndex + "," + p.x + "," + p.y);
    }
    strokeIndex++;
  }
  output.flush();
  output.close();
  println("Saved to mouse_data.csv");
}

void resetCanvas() {
  strokes.clear();
  background(255);
  println("Canvas and data reset.");
}

void loadCSV() { 
  try { 
  BufferedReader reader = createReader("mouse_data.csv"); 
    strokes.clear(); 
    String line = reader.readLine(); 
    int currentIndex = -1; 
  
  ArrayList<PVector> currentStroke = null; 
    while ((line = reader.readLine()) != null) { String[] values = split(line, ',');
    if (values.length == 3) { int strokeIndex = int(values[0]); 
    float x = float(values[1]); 
    float y = float(values[2]);

    if (strokeIndex != currentIndex) { currentStroke = new ArrayList<PVector>(); 
    strokes.add(currentStroke); currentIndex = strokeIndex;
 } 
  
  currentStroke.add(new PVector(x, y)); 
  }
} reader.close(); 

  println("Loaded from mouse_data.csv"); 

    } catch (Exception e) { println("Error loading CSV: " + e);
  } 
}

