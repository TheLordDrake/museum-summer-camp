void collision() {
    // Check if we touched a wall. If yes, then gameover
    gameOver = hasTouchedWall();
    
    //flower
    if (flower == true && ateFlower == false) {
        fill(0, 255, 255);
        rect(Fx, Fy, Fw, Fh);
        //flower touching plany?
        if (Fx >= x && Fx+Fw <= x+w) {
            if (Fy >= y && Fy+Fh <= y+h) {
                ateFlower = true;
            }
        }
    }
    
    //eat apple (aka apple touching plany?)
    if (Ax >= x && Ax+Aw <= x+w) {
        if (Ay >= y && Ay+Ah <= y+h) {
            ate = true;
        }
    }
}

boolean hasTouchedWall() {
    if (x+w > width) {
        return true;
    }
    if (x < 0) {
        return true;
    }
    if (y < 0) {
        return  true;
    }
    if (y+h > height) {
        return true;
    }

    return false;
}
