//rocket ship
PShape obj;
float rot = 0;
int x;
int y;
boolean crash = false;
float score = 0;
float hiScore = 0;
boolean restart = false;

//asteroids
Table table;
int rocks = 55;
int rock_S_min = 10;
int rock_S_max = 50;

int id,rx,ry,rz;

PImage startImg;
boolean title = true;

void setup(){
  size(600,600,P3D);
  noSmooth();
  shapeMode(CENTER);
  obj = loadShape("tinker.obj"); //do not change file names; position rocket in tinkercad upside down
  translate(width/2,height/2+150); // place the origin point while the obj is in it's initial position

  //make table header
  table = new Table();
  table.addColumn("id");
  table.addColumn("rx");
  table.addColumn("ry");
  table.addColumn("rz");
  table.addColumn("rs");
  
  //populate table at start
    for(int i = 0; i < rocks; ++i){
      TableRow newRow = table.addRow();
      newRow.setInt("id", i);
      newRow.setInt("rx", int(random(0,width)));
      newRow.setInt("ry", int(random(0,height)));
      newRow.setFloat("rz", int(random(-1000,-500)));  //use same number as max distance, just negative
      newRow.setFloat("rs", int(random(rock_S_min,rock_S_max)));
  }
  
  startImg = loadImage("start.png");
   
}//setup

void draw(){
  
  background(100);
  
  if(title == true){
    image(startImg,0,0);
  }
  
  //PLAY GAME
  if(restart == false && title == false){
  
  //ship
  pushMatrix();
  translate(width/2+75+x,height/2+200+y); //set origin point for rotation
  scale(3);
  shape(obj);
  popMatrix();
  score = score + 0.1;
  
displayRocks();

collision(); //crash detection

textSize(20);
text(int(score),width-40,30);

  }else if(title == false){
    
    //GAME OVER
    textSize(40);
    fill(255,0,0);
    text("Game Over!",200,300);
    textSize(20);
    fill(0);
    text("Score: " + int(score),200,325);    
    if(score > hiScore){
      hiScore = score;
    }    
    text("Hi Score: " + int(hiScore),200,350);
    text("Press Space to Restart!",200,400);
    
  }

  keyboard();
  
  
}//draw
