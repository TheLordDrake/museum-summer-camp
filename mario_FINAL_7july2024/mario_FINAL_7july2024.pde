
//player
int lives = 3;
int xStart = 10;
int x = xStart;
float yStart = 0;
float y = yStart;
int h = 20;
int w = 20;
boolean rising = false;
boolean falling = true;
float apex;
float jump = 130; //jump height
int jspeed = 10; //jump/fall speed

boolean gameOver = false;
boolean win = false;

//platforms
float tX = 350;
int tW = 20;
int tH = 30;
float tY = 0;
boolean onBar = false;


void setup(){
  
  size(500,300);
  
}

void draw(){

  background(212,235,247);
  
  if(gameOver == false && win == false){
    
    //rise
    if(rising == true && y > apex){
      y = y - jspeed;
    }
    
    //reach apex
    if(rising == true && y <= apex){
      rising = false;
      falling = true;
    }

  
  //stick the landing!
  if(onBar == true){
   falling = false;
    }

  //falling!
  if(onBar == false && rising == false){
    y = y + jspeed;
    if(y > height){ //fell too far!
      oops();
    }
  }
  
  //PLATFORMS  
  noStroke();  
  fill(200); 
  rect(0,200,200,20); //x,y,w,h
  rect(175,100,100,20);  
  rect(10,150,100,20); 
  rect(300,200,400,20);
  
  //door
  fill(0,100,100);
  rect(440,170,30,30);
  
  
  //draw player
  stroke(1);
  fill(100);
  rect(x,y,20,20);  
  
  mobs();
  
  collision(); //crash detection


 //display lives
 textSize(14);
 fill(0);
 text("lives: " + lives, width-60, 20);

  }//game over?
  
 if(gameOver == true){
   
  fill(0);
  textSize(40);
  text("Game Over!", 100,100);
  textSize(14);
  text("Press Spacebar to restart!",100,150);
  
 }//gameover
 
 if(win == true){
  fill(0);
  textSize(40);
  text("You Win!", 100,100);
  textSize(14);
  text("Press Spacebar to restart!",100,150);
 }
 
 keyboard();
 
//pos(); //optional, turn on for live coordinates
 
}//draw


void pos(){
  textSize(20);
  text(mouseX + "," + mouseY, 200, 30);
}
