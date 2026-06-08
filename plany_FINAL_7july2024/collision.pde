void collision(){
  
  //crash into wall = GAME OVER
  if(x+w > width){gameOver = true;}
  if(x < 0){gameOver = true;}
  if(y < 0){gameOver = true;}
  if(y+h > height){gameOver = true;}
  
  //flower
  if(flower == true && ateFlower == false){
    fill(0,255,255);
    rect(Fx,Fy,Fw,Fh);
    //flower touching plany?
    if(Fx >= x && Fx+Fw <= x+w){ 
      if(Fy >= y && Fy+Fh <= y+h){
        ateFlower = true;
      }
    }
  }
  
  //eat apple (aka apple touching plany?)
  if(Ax >= x && Ax+Aw <= x+w){ 
    if(Ay >= y && Ay+Ah <= y+h){
      ate = true;
    }
  }
  
}//void
