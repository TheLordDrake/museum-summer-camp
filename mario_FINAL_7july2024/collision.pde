color P,B,D;

void collision(){
   
  //examine single pixel in middle, bottom and X pixels down (x=fall speed) for landing/staying on object
   P = get(int(x+w/2),int(y+h+1)); 
  
   if(green(P) == 200){
     onBar = true;
   }else{onBar = false;}
   
  //examine pixel in middle of player to see if baddie touches it  
  B = get(int(x+w/2),int(y+h/2));  
  if(red(B) == 255){
    oops();
  }
  
  // rect(440,170,30,30); //door
    
  //examine pixel in middle OF DOOR to see if player touches door to win (or go to next level) 
  D = get(455,185);
  if(red(D) == 100){
    win = true;
    println("win");
  }  

}//void

//touch enemy or fall too far = life lost and reposition
void oops(){
    x = xStart;
    y = yStart;
    lives = lives - 1;
    if(lives < 0){gameOver = true;}
}
