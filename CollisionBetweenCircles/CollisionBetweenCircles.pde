
float x1, x2, y1, y2, r1, r2;
boolean growing = true;
float tStart;


void setup(){
  size(800,600);
  
  x1 = 100;
  x2 = 100;
  y1 = 300;
  y2 = 250;
  r1 = 100;
  r2 = 50;
  tStart = 0;
  
}

void draw(){
  x1 = mouseX;
  y1 = mouseY;
  
  float sumOfRadius = r1 + r2;
  float distOfCircles = sqrt(pow(x2 - x1,2) + pow(y2 - y1, 2));

  
  background(50);
  fill(255);
  if(distOfCircles < sumOfRadius){
  fill(255,0,0);
  }
 
   
  if(growing){
     r2++;
     if(r2 > 300){
       growing = false;
     }
   }else{
     r2--;
     if(r2 < 50){
       growing = true; 
     }
   }
   
   r1 = 200 + 100 *cos(tStart/4);


  circle(x1,y1,r1 * 2);
  circle(x2,y2,r2 * 2);
  tStart += 0.1;
}
