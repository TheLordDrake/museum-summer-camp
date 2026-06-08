
PImage intro, melon, cutMelon;

boolean startScreen = true;

//fruit
boolean startCut = false;
int fX = 200;
float fY = 0;
int fW = 100;
int fH = 100;
float speed = 2; //fall speed
float faster = 0.5; //how much faster to fall each time

int score = 0;
int hiScore = 0;
boolean gameOver = false;
boolean getPoint = false;
boolean cut = false;

void setup(){
  
  size(400,400);
  intro = loadImage("start.png");
  melon = loadImage("watermelon.png");
  cutMelon = loadImage("Cutwatermelon.png");
  
}//setup

void draw(){
  
  background(255);
  
  //title screen
  if(startScreen == true){
    image(intro,0,0);
  }  
  
  //start game 
  if(keyPressed && startScreen == true){
    if(key == ' '){ 
      startScreen = false;
    }
} 
  
  //play game
  if(gameOver == false && startScreen == false){
  
  //display uncut fruit
  if(cut == false){
    noStroke();
    strokeWeight(1);
    fill(0,255,0);
    fY = fY + speed;
    //rect(fX,fY,boxW,boxH,10);
    image(melon,fX,fY,fW,fH); //x,y,w,h
  }
  
  //display cut fruit
  if(cut == true){      
    noStroke();
    strokeWeight(1);
    fill(0,255,0);
    fY = fY + speed + 4;
    image(cutMelon,fX-50,fY,fW/2,fH/2);
    image(cutMelon,fX+50,fY+15,fW/2,fH/2);
    }
  
  //award point
  if(cut == true && getPoint == true){
      score = score + 1; //get a point
      if(score > hiScore){hiScore = score;}
      getPoint = false;
  }
   
  //cut = yes && fruit is gone: reset box  
  if(fY > height && cut == true){   
    cut = false;
    fY = -100;
    fX = int(random(75,width-75));
    speed = speed + faster;
  }
  
  //fruit missed: GAME OVER
  if(fY > height && cut == false){
    gameOver = true;
  }  
  
    //player
    stroke(255,0,0);
    strokeWeight(10);    
    line(mouseX, mouseY, pmouseX, pmouseY);
  
  collision();

  //display score while playing
  fill(0);
  textSize(18);
  text(score,width-30,25);

  }else if(startScreen == false){     
    
    //GAME OVER SCREEN
    fill(0);
    textSize(20);
    text("GAME OVER",100,100);
    text("Score: " + score, 100,125);
    text("Hi Score: " + hiScore, 100, 150);
    textSize(14);
    text("Press Spacebar to restart.",100,175);
    
  } 

//reset after restart
if(keyPressed && gameOver == true){
  if(key == ' '){  
    score = 0;
    fY = -100;
    speed = 2;
    gameOver = false;
  }
}
  
}//draw
