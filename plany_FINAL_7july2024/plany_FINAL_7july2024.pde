

//plany grows by adjusting delay between draw loop refreshes

boolean gameStart = true;
boolean gameOver = false;
boolean ateFlower = false;
int loopCounter = 0; //keep track for screen clear
int score = 0;
int hiScore = 0;

//planaria
float x = 50;
float y = 50;
int w = 20;
int h = 20;
float s = 15; //speed
float goX = 0; //keep going , controls initial speed
float goY = 0; //keep going
int clear = 60; //grow tail
boolean ate = false; //touch apple?

//background
int ground_r = 204;
int ground_g = 255;
int ground_b = 255;

//food
int Ax = 100;
int Ay = 100;
int Aw = 10;
int Ah = 10;

//flower
boolean flower = false;
int Fx=200, Fy=200, Fw=5, Fh=5;
int flowerChance = 4;
float r; //random

void setup(){
  size(300,300);
  frameRate(60);//speed control
  background(ground_r,ground_g,ground_b);
}

void draw(){

  collision();
  loopCounter = loopCounter + 1;
  noStroke();
  
  if(loopCounter >= clear){
    background(ground_r,ground_g,ground_b);
    loopCounter = 0;
  }

  //display apple if not eaten
  if(ate == false){
    fill(0,200,00);
    rect(Ax,Ay,Aw,Ah);
  }
 
  if(ateFlower == true){
      s = s-0.5; //decrease speed
      fill(0,255,0); rect(Fx,Fy,Fw,Fh); // hide flower
      Fx = int(random(Fw+10, width-Fw-10));
      Fy = int(random(Fy-10, height-Fh-10));
      flower = false;
      ateFlower = false;
  }
  
  //draw plany
  fill(200);
  x = x + goX;
  y = y + goY;
  rect(x,y,w,h,7); //x,y,w,h,corners
  fill(0);
  ellipse(x+7,y+8,5,8); //x,y,w,h  EYE
  ellipse(x+14,y+8,5,8); //x,y,w,h  EYE

  if(ate == true){
    clear = clear + 60;
    s = s+0.1; //increase speed
    score = score + 1;
    if(score > hiScore){hiScore = score;}
    ate = false;
    fill(255); rect(Ax,Ay,Aw,Ah); // hide apple
    Ax = int(random(Aw+10, width-Aw-10));
    Ay = int(random(Ay-10, height-Ah-10));
    background(ground_r,ground_g,ground_b);
    //chance for flower
    r = int(random(1,flowerChance));
    if(r == 2){flower = true;} else {flower = false;}
  }
  
//display score  
fill(0);
textSize(20);
text(score,width-40,20);
  
  if(gameOver == true){    
    background(0);
    fill(255,0,0);
    textSize(40);
    text("GAME OVER",50,150);
    fill(255);
    textSize(20);
    text("score: " + score, 50, 200);
    text("hi score: " + hiScore, 50, 225);
  }
  
  if(gameStart == true){    
    background(255);
    fill(200);
    textSize(80);
    text("Plany",50,125);
    textSize(24);
    text("the planaria",55,150);
    //fill(0);
    textSize(18);
    text("[Spacebar to start]", 55, 175);
  }
 
if(keyPressed){
    
    if(key == 'a'){x = x - s; goX = -s; goY = 0;}
    if(key == 'd'){x = x + s; goX = s; goY = 0;}
    if(key == 'w'){y = y - s; goY = -s; goX = 0;}
    if(key == 's'){y = y + s; goY = s; goX = 0;}
    if(key == ' '){
      //space bar to start over
      gameStart = false;
      background(ground_r,ground_g,ground_b);
      gameOver = false;
      score = 0;
      x = 50; y = 50;
      s = 1;
      goX = 0; goY = 0;
      clear = 60;
      r = 0;
  } 
}

}//draw
