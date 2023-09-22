void keyPressed(){
  if(key == 'w'){
    realProjectionVector[2] += 0.2;
  }
  if(key == 's'){
    realProjectionVector[2] -= 0.2;
  }
  if(key == 'a'){
    realProjectionVector[0] += 0.2;
  }
  if(key == 'd'){
    realProjectionVector[0] -= 0.2;
  }
  if(key == 'q'){
    realProjectionVector[1] += 0.2;
  }
  if(key == 'e'){
    realProjectionVector[1] -= 0.2;
  }
    if(key == 'z'){
    realProjectionVector[3] += 0.2;
  }
  if(key == 'c'){
    realProjectionVector[3] -= 0.2;
  }
  if(key == '1'){
    angle += radians(2);
  }
    if(key == '2'){
    angle += radians(15);
  }
    if(key == '3'){
    angle += radians(30);
  }
}
