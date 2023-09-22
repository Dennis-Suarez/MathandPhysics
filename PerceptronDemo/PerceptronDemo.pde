DataPoint[] trainingSet;
Perceptron brain;

int generation = 1;
int resetTimer = 0;

void setup(){
  size(1000, 800);
  frameRate(10);
  initTrainingSet();
  brain = new Perceptron();
}

void draw(){
  background(100);
  trainingSet[0].drawLine();
  for(DataPoint p : trainingSet){
    p.show();
    brain.feedforward(p);
  }
  drawPredictedLine();
  
  resetTimer++;
  if(resetTimer >= 60){
    resetTimer = 0;
    initTrainingSet();
  }
}

void initTrainingSet(){
  trainingSet = new DataPoint[500];
  for(int i = 0; i < trainingSet.length; i++){
    trainingSet[i] = new DataPoint();
  }
}

void drawPredictedLine(){
  float y1 = brain.linePrediction(-1);
  float y2 = brain.linePrediction(1);
  push();
  translate(width/2, height/2);
  fill(0, 255, 0);
  stroke(0, 255, 0);
  line(-width/2, y1 * height/2, width/2, y2 * height/2);
  pop();
}
