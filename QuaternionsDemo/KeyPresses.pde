void applyRotations(Quaternion q){
  v = q.mult(v);
  v2 = q.mult(v2);
  v3 = q.mult(v3);
  for(int i = 0; i < funCube.length; i++){
    funCube[i] = q.mult(funCube[i]);
  }
}

void keyCheck(){
  if(up){
    PVector tTmp;
    tTmp = new PVector();
    PVector.mult(v3, 4, tTmp);
    translation.x -= tTmp.x;
    translation.y -= tTmp.y;
    translation.z -= tTmp.z;


  }
  if(w){
    Quaternion q = new Quaternion(radians(-2), v);
    applyRotations(q);
  }
  if(s){
    Quaternion q = new Quaternion(radians(2), v);
    applyRotations(q);
  }
  if(a){
    Quaternion q = new Quaternion(radians(2), v2);
    applyRotations(q);
  }
  if(d){
    Quaternion q = new Quaternion(radians(-2), v2);
    applyRotations(q);
  }
  if(q){
    Quaternion q = new Quaternion(radians(2), v3);
    applyRotations(q);
  }
  if(e){
    Quaternion q = new Quaternion(radians(-5), v3);
    applyRotations(q);    
  }
}

void keyPressed() {
  if (keyCode == UP) {
    up = true;
  }
  if (key == 'd') {
    d = true;
  }
  if (key == 'a') {
    a = true;
  }
  if (key == 'w') {
    w = true;
  }
  if (key == 's') {
    s = true;
  }
  if (key == 'q') {
    q = true;
  }
  if (key == 'e') {
    e = true;
  }
}

void keyReleased(){
  if (keyCode == UP) {
    up = false;
  }
  if (key == 'd') {
    d = false;
  }
  if (key == 'a') {
    a = false;
  }
  if (key == 'w') {
    w = false;
  }
  if (key == 's') {
    s = false;
  }
  if (key == 'q') {
    q = false;
  }
  if (key == 'e') {
    e = false;
  }
}
