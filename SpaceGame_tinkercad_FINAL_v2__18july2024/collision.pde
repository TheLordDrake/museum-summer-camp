void collision(){
  
   loadPixels(); //load after all is drawn that you want to examine
    
    for (int i = 0; i < width*height; i++) {
       int nextpixel = i + 2;
       if(nextpixel >= width*height){nextpixel = 0;}
       
       //rocket cone color && rock color
       if(pixels[i] == color(245,131,31) && pixels[nextpixel] == color(255,255,255)){
         //if rocket color collides with object color
         restart = true;
       }
    }    
}//void
