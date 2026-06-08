void keyboard(){
  
  //keyboard controls
  if(keyPressed){
    if(key == 'a'){x=x-4;}
    if(key == 'd'){
      x=x+4;
      }
    if(key == 'w' && falling == false && rising == false){
      rising = true;
      apex = y - jump;
    }
    if(key == ' '){
      //restart game and reset everything
      gameOver = false;
      win = false;
      lives = 3;
          x = xStart;
    y = yStart;
    }
  }//if keypressed = false, then fall!
  
}//void
