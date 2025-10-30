void slitscan() {
    slitBuffer.beginDraw();
    slitBuffer.pushMatrix();
   

  int wave1 = int(map(sin(radians(frameCount*0.76+100)), -1, 1, 0, width));
  int wave2 = int(map(sin(radians(frameCount)), -1, 1, 0, width));


  int sx = wave1;
  int sy = 0;
  int sw = 50;
  int sh = height;

  int dx = wave2;
  int dy = 0;
  int dw = 50;
  int dh = height;
  x+=2;
  slitBuffer.copy(slitSource, sx, sy, sw, sh, dx, dy, dw, dh);
  slitBuffer.popMatrix();
  slitBuffer.endDraw();
}

void composingTitle(){
    titleComposite.beginDraw();
    
    
    if(frameCount != 0 && frameCount % 12 == 0){
      posterTitleIndex = int(random(1, 5));
      titleSwitch = true;
    }
    
    if(titleSwitch && frameCount % 13 == 0){
      posterTitleIndex++;
    }

    if(titleSwitch && frameCount % 14 == 0){
      posterTitleIndex++;
    }

    if(titleSwitch && frameCount % 15 == 0){
      titleSwitch = false;
      posterTitleIndex = 0;
    }
    titleComposite.image(posterTitles[posterTitleIndex], 0, 0);
    
    
    titleComposite.image(titleNonblendImg, 0, 0);
    
    titleComposite.endDraw();
}