float[] rotateObjectZW(float[] v, float angle){
  float[][] rotationMatrix = new float[][]{
    {cos(angle), -sin(angle), 0, 0},
    {sin(angle), cos(angle), 0, 0},
    {0, 0, 1, 0},
    {0, 0, 0, 1}
  };
  
  float[] rotatedV = new float[v.length];
  
  for(int i = 0; i < rotationMatrix.length; i++){
    float result = 0;
    for(int j = 0; j < v.length; j++){
      result += rotationMatrix[i][j] * v[j];
    }
    rotatedV[i] = result;
  }
  
  return rotatedV;
}

float[] rotateObjectXY(float[] v, float angle){
  float[][] rotationMatrix = new float[][]{
    {1, 0, 0, 0},
    {0, 1, 0, 0},
    {0, 0, cos(angle), -sin(angle)},
    {0, 0, sin(angle), cos(angle)}
  };
  
  float[] rotatedV = new float[v.length];
  
  for(int i = 0; i < rotationMatrix.length; i++){
    float result = 0;
    for(int j = 0; j < v.length; j++){
      result += rotationMatrix[i][j] * v[j];
    }
    rotatedV[i] = result;
  }
  
  return rotatedV;
}

float[] rotateObjectXZ(float[] v, float angle){
  float[][] rotationMatrix = new float[][]{
    {1, 0, 0, 0},
    {0, cos(angle), 0, -sin(angle)},
    {0, 0, 1, 0},
    {0, sin(angle), 0, cos(angle)}
  };
  
  float[] rotatedV = new float[v.length];
  
  for(int i = 0; i < rotationMatrix.length; i++){
    float result = 0;
    for(int j = 0; j < v.length; j++){
      result += rotationMatrix[i][j] * v[j];
    }
    rotatedV[i] = result;
  }
  
  return rotatedV;
}

float[] rotateObjectYW(float[] v, float angle){
  float[][] rotationMatrix = new float[][]{
    {cos(angle), 0, -sin(angle), 0},
    {0, 1, 0, 0},
    {sin(angle), 0, cos(angle), 0},
    {0, 0, 0, 1}
  };
  
  float[] rotatedV = new float[v.length];
  
  for(int i = 0; i < rotationMatrix.length; i++){
    float result = 0;
    for(int j = 0; j < v.length; j++){
      result += rotationMatrix[i][j] * v[j];
    }
    rotatedV[i] = result;
  }
  
  return rotatedV;
}
