
void keyboard(){
  
    //keyboard controls
  if(keyPressed){
    if(key == 'a'){x=x-4;}
    if(key == 'd'){x=x+4;}
    if(key == 'w'){y=y-4;}
    if(key == 's'){y=y+4;}
    if(key == ' ' && title == true){
      title = false;
    }
    if(key == ' ' && restart == true){
      //restart
      score = 0;
      x=0;
      y=0;
      resetTable();
      restart = false;
    }//if
  }//keypressed 
}//void
