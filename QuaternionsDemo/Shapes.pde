void initFunCube(){
  funCube = new PVector[]{
    new PVector(-25, -25, -25),
    new PVector( 25, -25, -25),
    new PVector( 25,  25, -25),
    new PVector(-25,  25, -25),
    new PVector(-25, -25,  25),
    new PVector( 25, -25,  25),
    new PVector( 25,  25,  25),
    new PVector(-25,  25,  25)
  };
}

void initPlane(){
  plane = new PVector[]{
  new PVector(-500, 0, -500),
  new PVector(-500, 0,  500),
  new PVector( 500, 0,  500),
  new PVector( 500, 0, -500)
  };
}

void drawPlane(){
  textureWrap(REPEAT);
  textureMode(NORMAL);
  beginShape(QUADS);
  texture(pTexture);
  fill(255);
    vertex(plane[0].x, plane[0].y, plane[0].z, 0, 0);
    vertex(plane[1].x, plane[1].y, plane[1].z, 0, 1);
    vertex(plane[2].x, plane[2].y, plane[2].z, 1, 1);
    vertex(plane[3].x, plane[3].y, plane[3].z, 1, 0);
  endShape();
}

void drawCube(){
  fill(255);
  stroke(150);
  strokeWeight(1);
  beginShape(QUADS);
  
  // FRONT and BACK faces
  for(int i =0; i < 8; i++){
    vertex(funCube[i].x, funCube[i].y, funCube[i].z);
  }    
  
  // Top Face
  vertex(funCube[3].x, funCube[3].y, funCube[3].z);
  vertex(funCube[2].x, funCube[2].y, funCube[2].z);
  vertex(funCube[6].x, funCube[6].y, funCube[6].z);
  vertex(funCube[7].x, funCube[7].y, funCube[7].z);
  
  // Bottom Face
  vertex(funCube[0].x, funCube[0].y, funCube[0].z);
  vertex(funCube[1].x, funCube[1].y, funCube[1].z);
  vertex(funCube[5].x, funCube[5].y, funCube[5].z);
  vertex(funCube[4].x, funCube[4].y, funCube[4].z);
  
  // Left Face
  vertex(funCube[0].x, funCube[0].y, funCube[0].z);
  vertex(funCube[3].x, funCube[3].y, funCube[3].z);
  vertex(funCube[7].x, funCube[7].y, funCube[7].z);
  vertex(funCube[4].x, funCube[4].y, funCube[4].z);
  
  // Right Face
  vertex(funCube[1].x, funCube[1].y, funCube[1].z);
  vertex(funCube[2].x, funCube[2].y, funCube[2].z);
  vertex(funCube[6].x, funCube[6].y, funCube[6].z);
  vertex(funCube[5].x, funCube[5].y, funCube[5].z);
  
  endShape();
}
