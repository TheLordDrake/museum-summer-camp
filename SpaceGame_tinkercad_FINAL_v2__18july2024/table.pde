
void displayRocks(){ 
  //load table  
  for(int i = 0; i < table.getRowCount(); ++i){  
    
      //get table data
      int ID = table.getInt(i, "id"); 
      int rX = table.getInt(i, "rx");
      int rY = table.getInt(i, "ry");  
      float rZ = table.getFloat(i, "rz");
      int rS = table.getInt(i,"rs");
  
     //reset rocks when past
     if(rZ > 400){
     rZ = 0;
     rX = int(random(0,width));
     rY = int(random(0,height));
     }else{
     //move rocks  
     rZ = rZ+5;
   }
   
     //save values to table
     TableRow row = table.findRow(str(ID), "id"); 
     if(row != null){
     row.setFloat("rx",rX);
     row.setFloat("ry",rY);
     row.setInt("rs",rS);
     row.setFloat("rz",rZ);
   }
     //draw rocks
     pushMatrix();
     if(rZ < 100)fill(150);
     if(rZ >= 100)fill(255);
     translate(rX,rY,rZ);
     box(rS);
     popMatrix();
  
  }//for
}//void


void resetTable(){  

   for(int i = 0; i < rocks; ++i){
     int ID = table.getInt(i, "id"); 
     TableRow row = table.findRow(str(ID), "id"); 
     if(row != null){
     //row.setFloat("id",i);
     row.setFloat("rx",int(random(0,width)));
     row.setFloat("ry",int(random(0,height)));
     row.setInt("rs", int(random(rock_S_min,rock_S_max)));
     row.setFloat("rz", int(random(-1500,-1000))); 
   }
  } 
}
