void keyPressed() {
  if (key == 'f') {
    saveFrame(frameCount + ".png");
  }
}

int sfCompute(int s, int f) {
  int sf = s * 24 + f;
  return sf;
}

void showExhibits(int sphereDetailFactor){
    for(int i = 0; i < sphereDetailFactor; i++){
        pushMatrix();
        translate(randomArrX[i], randomArrY[i], randomArrZ[i]);
        
        image(exhibits[i], 0, 0);
        translate(0,exhibits[i].height);
        image(exhibitLabels[i], 0, 0);
        popMatrix();
    }
}

void showArtistNames(){
  textFont(geistMono);
  fill(bgColor);
  pushMatrix();
  translate(width/4,-height/2, -depth*3/8);
  for(int i = 0; i < nameCounter; i ++){
    pushMatrix();
    translate(0,0.007*height*i);
    text(i, 0, 0);
    text(artists[i], 0.018*width, 0);

    popMatrix();
  }
  if(nameCounter < artists.length && 0.007*height*nameCounter < height){
    nameCounter++;
  } else {
    // print(nameCounter); 
    //ends at 143
  }
  popMatrix();
}