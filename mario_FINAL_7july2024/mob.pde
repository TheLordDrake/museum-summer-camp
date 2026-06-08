
int mobX_max = 50;
int mobX_min = 25;
int mobX_origin = 130;
int mobX = mobX_origin;
String mob_dir = "left"; // baddie direction
int mobY = 185;

void mobs(){
  
  noStroke();
  fill(255,0,0);
  rect(mobX,mobY,15,15,5);
  
  if(mob_dir == "left" && mobX > mobX_origin-mobX_min){
    mobX = mobX - 1;
  }else{mob_dir = "right";}
  
    if(mob_dir == "right" && mobX < mobX_origin+mobX_max){
    mobX = mobX + 1;
  }else{mob_dir = "left";}
  
}//void
