ArrayList<ArrayList<PVector>> strokes;
ArrayList<PVector> currentStroke;

void setup() {
  size(800, 600);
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
   BufferedReader reader = createReader("points.csv");
  String line = null;
  try {
    while ((line = reader.readLine()) != null) {
      String[] pieces = split(line, ',');
      float x = float(pieces[0]);
      float y = float(pieces[1]);
      circle(x,y,20);
    }
    reader.close();
  } catch (IOException e) {
    e.printStackTrace();
  }
}
