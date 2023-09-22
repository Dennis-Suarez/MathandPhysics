float angle = 0;
float[] realProjectionVector = new float[]{0, 0, 0, 2};
float[] projectionVector = new float[]{0, 0, 0, 1};

void setup() {
  size(800, 800, P3D);
  frameRate(155);
}

void draw() {
  background(0);
  lights();

  float[][] rotatedHCubeV = hCubeV.clone();
  projectionVector = realProjectionVector.clone();
  //projectionVector = rotateObjectXY(projectionVector, angle);
  //projectionVector = rotateObjectZW(projectionVector, angle);

  for (int i = 0; i < rotatedHCubeV.length; i++) {
    //rotatedHCubeV[i] = rotateObjectXZ(rotatedHCubeV[i], angle/4);
    //rotatedHCubeV[i] = rotateObjectZW(rotatedHCubeV[i], angle/4);
    rotatedHCubeV[i] = rotateObjectXY(rotatedHCubeV[i], angle/8);
    //rotatedHCubeV[i] = rotateObjectYW(rotatedHCubeV[i], angle/4);
  }
  println("W0: " + rotatedHCubeV[0][3]);
  println("W1: " + rotatedHCubeV[8][3]);
  //orthographicProjection();
  perspectiveProjection(rotatedHCubeV, 25);

  //camera(200 * cos(angle/4), -30, 200 * sin(angle/4), 0, 0, 0, 0, 1, 0);
  camera(60, -20, 80, 0, 0, 0, 0, 1, 0);

    angle += PI/120;

}

void perspectiveProjection(float[][] r, int s) {
  float[][] hCubeProjected = new float[r.length][3];
  for (int i = 0; i < r.length; i++) {
    float[] dirVector = new float[]{
      r[i][0] - projectionVector[0],
      r[i][1] - projectionVector[1],
      r[i][2] - projectionVector[2],
      r[i][3] - projectionVector[3]
    };

    float t = -projectionVector[3] / dirVector[3];

    hCubeProjected[i][0] = projectionVector[0] + t * dirVector[0];
    hCubeProjected[i][1] = projectionVector[1] + t * dirVector[1];
    hCubeProjected[i][2] = projectionVector[2] + t * dirVector[2];

    push();
    hCubeProjected[i][0] *= s;
    hCubeProjected[i][1] *= s;
    hCubeProjected[i][2] *= s;
    translate(hCubeProjected[i][0], hCubeProjected[i][1], hCubeProjected[i][2]);
    fill(200);
    stroke(5);
    noStroke();
    sphere(1);
    pop();
  }

  int edgeIndex = 0;
  for (int[] e : hCubeE) {
    float[] vertexA = hCubeProjected[e[0]];
    float[] vertexB = hCubeProjected[e[1]];
    if (edgeIndex < 12) stroke(0, 0, 222);
    else if (edgeIndex < 24) stroke(222, 0, 0);
    else stroke(60);
    strokeWeight(8);
    line(vertexA[0], vertexA[1], vertexA[2], vertexB[0], vertexB[1], vertexB[2]);
    edgeIndex++;
  }
}

void orthographicProjection() {
  for (float[] v : hCubeV) {
    float[] scaledV = new float[]{v[0]*50, v[1]*50, v[2]*50};
    push();
    translate(scaledV[0], scaledV[1], scaledV[2]);
    noStroke();
    sphere(5);
    pop();
  }

  for (int[] e : hCubeE) {
    float[] scaledA = new float[]{hCubeV[e[0]][0]*50, hCubeV[e[0]][1]*50, hCubeV[e[0]][2]*50};
    float[] scaledB = new float[]{hCubeV[e[1]][0]*50, hCubeV[e[1]][1]*50, hCubeV[e[1]][2]*50};
    stroke(222);
    line(scaledA[0], scaledA[1], scaledA[2], scaledB[0], scaledB[1], scaledB[2]);
  }
}
