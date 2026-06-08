void obstacles(){
  
  //tree movement   
  if(tX > -50){ //move left
    tX = tX - tSpeed;
  }else{
    //reset once it has gone by
    tX = width+int(random(5,200)); //restart location
    tW = int(random(15,40));
    tH = int(random(5,50));
    tSpeed = tSpeed + 0.5;
  }
  
  //draw tree
  noStroke();
  fill(0,255,0);
  rect(tX,ground-tH,tW,tH); //x,y,w,h
  
}
