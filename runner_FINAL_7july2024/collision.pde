void collision(){
  
   loadPixels(); //load after all is drawn that you want to examine
    
    for (int i = 0; i < width*height; i++) {
       int nextpixel = i + 2;
       if(nextpixel >= width*height){nextpixel = 0;}
       
       //player color && obstacle color
       if(pixels[i] == color(100) && pixels[nextpixel] == color(0,255,0)){
         gameOver = true;
       }
    }    
}//void
