
int ground = 200;

//player
int x = 10;
float y = 0;
int h = 20;
int w = 20;
boolean rising = false;
boolean falling = true;
float apex;
float jump = 130; //jump height
int jspeed = 6; //jump speed

float score = 0;
float hiScore = 0;
boolean gameOver = false;

//tree
float tX = 350;
float tY = 0;
int tW = 20;
int tH = 30;
float tSpeed = 2;


void setup(){
  
  size(500,300);
  
}

void draw(){

  background(212,235,247); //r,g,b
  
  if(gameOver == false){
  
  //ground
  noStroke();
  fill(200);
  rect(0,ground,width,200); //x,y,w,h
  
  //GRAVITY
  
      //rise
      if(rising == true && y > apex){
        y = y - jspeed;
      }
      
      //reach apex
      if(rising == true && y <= apex){
        rising = false;
        falling = true;
        apex = 0;
      }
    
      //fall!
      if(falling == true && y+h < ground){ //keep on ground
        y = y + jspeed;
      }
    
      //stick the landing!
      if(y+h >= ground){ //keep above ground
        y = ground-h;
        falling = false;
      }
 
  //draw player
  stroke(1);
  fill(100);
  rect(x,y,20,20);    
  
  obstacles();
  collision(); //crash detection
  
  //happy little sun
  fill(255,255,0);
  ellipse(width-50,50,50,50);  
  
  //score
  score = score + 0.1;
  fill(0);
  textSize(20);
  text(int(score),width-40,height-20);


  }//game over?
  
 if(gameOver == true){
   
  fill(0);
  textSize(40);
  text("Game Over!", 100,100);
  textSize(20);
  text("Score: " + int(score),100,150);
  if(score > hiScore){
    hiScore = score;
  }
  text("Hi Score: " + int(hiScore),100,175);
  textSize(14);
  text("Press Spacebar to restart!",100,200);
 }
 
 keyboard();
  
}//draw
