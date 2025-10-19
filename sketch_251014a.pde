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
    beginShape();
    for (PVector p : strokePts) {
      vertex(p.x, p.y);
    }
    endShape();//end it
  }

  fill(0,0,0);
  text("Drag to draw | Press 'S' to save | Press 'L' to load | Press 'R' to reset", 10, height - 20);
}

void mousePressed() {
  //New line
  currentStroke = new ArrayList<PVector>();
  strokes.add(currentStroke);
}

void mouseDragged() {
  //draw
  if (currentStroke != null) {
    currentStroke.add(new PVector(mouseX, mouseY));
  }
}

void keyPressed() {
  if (key == 's') saveJSONFile();
  else if (key == 'r') resetCanvas();
  else if (key == 'l') loadJSONFile();
}

void saveJSONFile() {
  JSONObject root = new JSONObject();
  JSONArray strokesArray = new JSONArray();

  for (ArrayList<PVector> strokePts : strokes) {
    JSONArray strokeArray = new JSONArray();
    for (PVector p : strokePts) {
      JSONObject point = new JSONObject();
      point.setFloat("x", p.x);
      point.setFloat("y", p.y);
      strokeArray.append(point);
    }
    strokesArray.append(strokeArray);
  }

  root.setJSONArray("strokes", strokesArray);
  saveJSONObject(root, "canvas_save.json");
  println("Saved to canvas_save.json");
}

void loadJSONFile() {
  try {
    JSONObject fileSave = loadJSONObject("canvas_save.json");
    JSONArray strokesArray = fileSave.getJSONArray("strokes");

    strokes.clear();

    for (int i = 0; i < strokesArray.size(); i++) {
      JSONArray strokeArray = strokesArray.getJSONArray(i);
      ArrayList<PVector> strokePts = new ArrayList<PVector>();

      for (int j = 0; j < strokeArray.size(); j++) {
        JSONObject point = strokeArray.getJSONObject(j);
        float x = point.getFloat("x");
        float y = point.getFloat("y");
        strokePts.add(new PVector(x, y));
      }

      strokes.add(strokePts);
    }

    println("Loaded from canvas_save.json");
  } 
  catch (Exception e) {
    println("Error loading JSON: " + e);
  }
}

void resetCanvas() {
  strokes.clear();
  background(255);
  println("Canvas and data reset.");
}
