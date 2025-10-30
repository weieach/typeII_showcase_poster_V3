int x = 0;
int depth;
int twirlingFrameCount = 0;
int fontSize;
int[] randomArrX = new int[9];
int[] randomArrY = new int[9];
int[] randomArrZ = new int[9];
int nameCounter = 0;
int posterTitleIndex = 0;

PFont geistMono;
PFont geist;

color inverseBG = #DFDBDA;
color bgColor = #1D1F20;

String[] artists;

Boolean titleSwitch = false;

PImage[] exhibits = new PImage[9];
PImage[] exhibitLabels = new PImage[9];
PImage[] posterTitles = new PImage[7];
PImage posterBackdrop;
PImage eventsImg;
PImage aboutImg;
PImage slitSource;
PImage titleMainImg;
PImage titleNonblendImg;

PGraphics twirlingBuffer;
PGraphics slitBuffer;
PGraphics titleComposite;

void setup() {
  size(1414, 2000, P3D);
  depth = int(width * 0.4);
  pixelDensity(2);
  fontSize = int(width * 0.007);

  imageMode(CENTER);

  posterBackdrop = loadImage("poster-backdrop.png");
  eventsImg = loadImage("data/box-left-side(events).png");
  aboutImg = loadImage("data/box-right-side(about).png");
  geistMono = createFont("data/GeistMono-VariableFont_wght.ttf", fontSize);
  geist = createFont("data/Geist-VariableFont_wght.ttf", fontSize*6);
  slitSource = loadImage("data/slitscan-source.png");
  titleMainImg = loadImage("data/poster-title.png");
  titleNonblendImg = loadImage("data/poster-title-nonblend.png");

  frameRate(24);

  eventsImg.resize(int(width * 0.218), 0);
  posterBackdrop.resize(width,0);

  aboutImg.resize(depth, 0);
  slitSource.resize(width, 0);
  titleMainImg.resize(width, 0);
  titleNonblendImg.resize(width, 0);
  artists = loadStrings("artist_names.txt");

  twirlingBuffer = createGraphics(width/2, height/2);
  slitBuffer = createGraphics(width, int(height * 0.275), P3D);
  titleComposite = createGraphics(width, height, P3D);

  for(int i = 0; i < posterTitles.length; i++) {
    posterTitles[i] = loadImage("data/poster-titles/poster-title-"+ i + ".png");
    posterTitles[i].resize(width, 0);
  }

  for (int i = 0; i < exhibits.length; i++) {
    int imgNum = i + 1;
    exhibits[i] = loadImage("data/exhibits/"+ imgNum + ".png");
    exhibits[i].resize(int(exhibits[i].width * 0.48), 0);
    exhibitLabels[i] = loadImage("data/exhibit-labels/"+ imgNum + ".png");
    exhibitLabels[i].resize(int(exhibitLabels[i].width * 0.48), 0);
    randomArrX[i] = int(random(-width/2+width/12, width/2-width/12));
    randomArrY[i] = int(random(-height/6, height/2));
    randomArrZ[i] = int(random(depth/3, depth*2/3));
  }
}

///Users/wyc/Desktop/Type_II/typeII_showcase_poster_V3/sketch/sketch.pde

void draw() {
  background(100);
  imageMode(CENTER);
  translate(width/2, height/2);
  textFont(geistMono);

  //for preview convenience
  scale(0.6);


  // rotateY(map(mouseX, 0, width, -PI, PI));
  rotateY(map(frameCount, 0, sfCompute(6,0), -PI/2, PI/2));

  noFill();
  stroke(0);
  box(width, height, depth);


  //backdrop
  pushMatrix();
  translate(0, 0, -depth/2);
  fill(inverseBG);
  noStroke();
  // rect(-width/2, -height/2, width, height);
  image(posterBackdrop, 0, 0);

  slitscan();
  image(slitBuffer, 0, -height/3);
  composingTitle();
  image(titleComposite, 0, 0);
  
  
  //   blendMode(DIFFERENCE);
  popMatrix();


  //artist
  showArtistNames();

  //front left
  pushMatrix();
  imageMode(CORNER);
  translate(-width/2, -height/2, depth/2);
  image(eventsImg, 0, height - eventsImg.height);
  fill(inverseBG);
  
  popMatrix();

  //left
  // pushMatrix();
  // rotateY(-PI/2);
  // showArtistNames();
  // popMatrix();



  //right-1
  
  pushMatrix();
  translate(width/2, -height/2, -depth/2);
  rotateY(-PI/2);
  // rotateX(PI/2);
  image(aboutImg, 0, 0);
  fill(bgColor);

  popMatrix();

  //right-2
  pushMatrix();
  translate(width/2 + 1, -height/2, depth/2);
  rotateY(PI/2);
  // rotateX(PI/2);
  image(aboutImg, 0, 0);
  translate(depth*0.2,height/1.5, 5);
  textFont(geist);
  text("Feb - May 12,", 0, 0);
  text("2008", 0, height/40);
  translate(0, height/40*3);
  textSize(fontSize*4);
  text("MoMA, Floor 6,", 0, 0);
  text("Exhibition Galleries", 0, height/40);
  popMatrix();

  pushMatrix();
  stroke(0);
  fill(inverseBG);
  int sphereDetailFactor = int(map(sin(frameCount/12), -1, 1, 0, 9));
  sphereDetail(3 * sphereDetailFactor + 3);
  sphere(height/10);
  translate(0,-height/10,-depth/2);
  showExhibits(sphereDetailFactor);
  popMatrix();

  //   twirling();

  if (frameCount %5 == 0) {
    twirlingFrameCount++;
  }

  if(frameCount <= sfCompute(6,0)){
   saveFrame("frames/frame-####.png");
  }
}
