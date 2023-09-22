ArrayList<KochLine> lines;

void setup() {
  size(900, 900);
  lines = new ArrayList<KochLine>();
  PVector a = new PVector(0, 300);
  PVector b = new PVector(width, 300);
  lines.add(new KochLine(a, b));
}

void draw() {
  background(111);

  for (KochLine l : lines) {
    l.start.add(0, random(0.1, 5));
    l.end.add(0, random(0.1, 5));
    if(l.start.y > height) l.start.y = 0;
    if(l.end.y > height) l.end.y = 0;
    l.display();
    
  }


  //drawCircle(width/2, height/2, 400);
  //drawSquare(width/2, height/2, 400);
  //cantor(10, 10, width - 20);
}

void mousePressed() {
  generate();
}

void generate() {
  // Create the next ArrayList...
  ArrayList next = new ArrayList<KochLine>();

  // ...for every current line.
  for (KochLine l : lines) {

    PVector a = l.kochA();
    PVector b = l.kochB();
    PVector c = l.kochC();
    PVector d = l.kochD();
    PVector e = l.kochE();

    //[full] Add four new lines. (We need to figure out how
    // to compute the locations of these lines!)
    next.add(new KochLine(a, b));
    next.add(new KochLine(b, c));
    next.add(new KochLine(c, d));
    next.add(new KochLine(d, e));
    //[end]
  }
  // The new ArrayList is now the
  // one we care about!
  lines = next;
}

void cantor(float x, float y, float len) {
  if (len < 5) return;

  line(x, y, x+len, y);

  y += 20;

  cantor(x, y, len/3);
  cantor(x+len*2/3, y, len/3);
}


void drawCircle(float x, float y, float radius) {
  noFill();
  ellipse(x, y, radius, radius);
  if (radius > 10) {
    radius *= 0.5f;
    // The drawCircle() function is
    // calling itself recursively.
    drawCircle(x + radius, y, radius);
    drawCircle(x - radius, y, radius);
    drawCircle(x, y + radius, radius);
    drawCircle(x, y - radius, radius);
  }
}

void drawSquare(float x, float y, float radius) {
  noFill();
  rectMode(CENTER);
  square(x, y, radius);
  if (radius > 10) {
    radius *= 0.5f;
    // The drawCircle() function is
    // calling itself recursively.
    drawSquare(x + radius, y + radius, radius);
    drawSquare(x - radius, y + radius, radius);
    drawSquare(x - radius, y - radius, radius);
    drawSquare(x + radius, y - radius, radius);
  }
}
