void keyboard(){
  
  //keyboard controls
  if(keyPressed){
    if(key == 'a'){x=x-4;}
    if(key == 'd'){x=x+4;}
    if(key == 'w' && falling == false && rising == false){
      rising = true;
      apex = y - jump;
    }
    if(gameOver == true && key == ' '){
      //restart game and reset everything
      gameOver = false;
      score = 0;
      tX = width+100;
      x = 10;
    }//if
  }//keypressed  
}//void
