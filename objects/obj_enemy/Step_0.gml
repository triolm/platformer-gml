if(x > startX + 75){
	Xdirection = -1;
	x -=2;
}
else if(x < startX - 75){
	Xdirection = 1;
	x += 2;
}
x += 2*Xdirection;

show_debug_message(Xdirection);

image_xscale = Xdirection;
image_speed = .3