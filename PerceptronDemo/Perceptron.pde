class Perceptron {
  float w0;
  float w1;
  float w2;
  float output;
  int prediction;
  
  Perceptron(){
    w0 = random(-1.0, 1.0);
    w1 = random(-1.0, 1.0);
    w2 = random(-1.0, 1.0);
  }
  
  void feedforward(DataPoint p){
    output = p.x * w0 + p.y * w1 + p.bias * w2 ;
    prediction = activation(output);
    // We train the model from this point on
    int error = calcError(p.desiredAnswer);
    adjust(error, p);
    
    push();
    if(error == 0) fill(0, 200, 0);
    else fill(255, 0, 0);
    translate(width/2, height/2);
    noStroke();
    circle(p.x * width/2, p.y * height/2, 7);
    pop();
  }
  
  int activation(float result){
    if(result >= 0) return 1;
    else return -1;
  }
  
  int calcError(int desiredAnswer){
    return desiredAnswer - prediction;
  }
  
  void adjust(int error, DataPoint p){
    w0 += error * p.x * 0.001;
    w1 += error * p.y * 0.001;
    w2 += error * p.bias * 0.001;
  }
  
  float linePrediction(float x){
    return -(w2/w1) - (w0/w1) * x;
  }
  
}
