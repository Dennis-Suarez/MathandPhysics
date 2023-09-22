class DataPoint {
  float x; // X coordinate in the space of -1 -> 1
  float y; // Y coordinate in the space of -1 -> 1
  float bias; // bias variable
  int desiredAnswer;
  
  // Variables for function of a slope
  float m = 2;
  float b = 0.7;
  
  // Constructor for DataPoint
  // Initialize X and Y, and calculate the point on the line; ie; desiredAnswer
  DataPoint(){
    x = random(-1.0, 1.0);
    y = random(-1.0, 1.0);
    bias = 1;
    
    float yLine = f(x);
    //if(yLine >= y) desiredAnswer = 1;
    //else desiredAnswer = -1;
    
    desiredAnswer = yLine >= y ? 1 : -1; // Ternary Operator
    
  }
  
  void show(){
    
    if(desiredAnswer >= 0) fill(0, 0, 255);
    else fill(0, 255, 255);
    
    push();
    translate(width/2, height/2);
    circle(x * width/2, y * height/2, 10);
    pop();
  }
  
  float f(float x){
    return m * x + b;
  }
  
  void drawLine(){
    float y0 = f(-1);
    float y1 = f(1);
    push();
    translate(width/2, height/2);
    line(-1 * width/2, y0 * height/2, 1 * width/2, y1 * height/2);
    pop();
  }
}
