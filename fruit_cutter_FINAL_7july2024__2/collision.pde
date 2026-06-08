void collision(){
  
   loadPixels(); //load after all is drawn that you want to examine
    
    for (int i = 0; i < width*height; i++) {
       int nextpixel = i + 2;
       if(nextpixel >= width*height){nextpixel = 0;}
       
       //cutter color && melon color collision
       if(mousePressed && pixels[i] == color(255,0,0) && pixels[nextpixel] == color(2,124,0)){
         cut = true;
         getPoint = true;         
       }
    }
}//void
