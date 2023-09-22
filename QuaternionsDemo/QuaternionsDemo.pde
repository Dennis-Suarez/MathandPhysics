// Optional homework
// add more objects to the scene
// remap controls with a controller


PVector v = new PVector(1, 0, 0);
PVector v2 = new PVector(0, 1, 0);
PVector v3 = new PVector(0, 0, 1);

// Shapes
PVector[] funCube;
PVector[] plane;

PImage pTexture;

boolean w, s, q, e, a, d, up;
PVector translation = new PVector(0,0,0);

void setup(){
  size(800, 800, P3D);
  frameRate(60);
  initFunCube();
  initPlane();
  pTexture = loadImage("Texture.png");
  
}

void draw(){
  keyCheck();
  background(20);
  directionalLight(126, 126, 126, 0, 0, -1);
  ambientLight(102, 102, 102);
  
  push();
    translate(translation.x,100 + translation.y, translation.z);
    drawPlane();
  pop();
  
  camera(0,0,0,
         v3.x, v3.y, v3.z, 
         v2.x, v2.y, v2.z);
  //push();
  //translate(v3.x * 500, v3.y * 500, v3.z * 500);
  ////drawCube();
  //drawAxes();
  //pop();
 
}

void drawAxes(){
 stroke(255, 200, 200);
  strokeWeight(6);
  line(0, 0, 0, v.x * 100, v.y * 100, v.z * 100);
  stroke(200, 255, 200);
  strokeWeight(6);
  line(0, 0, 0, v2.x * 100, v2.y * 100, v2.z * 100);
  stroke(200,200,255);
  line(0, 0, 0, v3.x * 100, v3.y * 100, v3.z * 100);
}
