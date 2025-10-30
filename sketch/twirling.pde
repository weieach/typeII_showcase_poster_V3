void twirling() {
  color fg = 0;


  twirlingBuffer.beginDraw();
  //twirlingBuffer.background(inverseBG);

  int tiles = 120;
  float step = 360 / tiles;
  twirlingBuffer.fill(fg);
  twirlingBuffer.pushMatrix();

  

  for (int i = 0; i < tiles; i++) {
    twirlingBuffer.fill(fg);

    twirlingBuffer.rotate(radians(i*step * twirlingFrameCount * 1));
    twirlingBuffer.translate(i*3, 0);

    twirlingBuffer.pushMatrix();


    twirlingBuffer.text(artists[i], 35, 35);

    twirlingBuffer.rect(0, 0, 35, 35);

    twirlingBuffer.popMatrix();
  }


  twirlingBuffer.popMatrix();
  twirlingBuffer.endDraw();

  image(twirlingBuffer, 0, 0);
  twirlingBuffer.clear();
}

