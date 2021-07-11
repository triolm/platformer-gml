if(dashing == false){	
	//check for key press and accelerate
	if(!keyboard_check(ord("D")) - keyboard_check(ord("A")) == 0){ 
		if(keyboard_check(ord("D")) and dx < walkSpeed){
			dx += .07*walkSpeed;
		}
		if(keyboard_check(ord("A")) and dx > -1*walkSpeed){
			dx -= .07*walkSpeed;
		}
	}
	//round dx
	else{
		dx = dx - (sign(dx));
		dx -= dx%1;
	}
}
//change character direction
if(dx != 0){
	image_xscale = dx > 0 ? 1 : -1;
}

//check for X collision
if(place_free(x+dx,y)){
	x = x + dx;
}
else{
	while(place_free(x+sign(dx),y)){
		x = x + sign(dx);
	}
	//wall jump
	if(keyboard_check(vk_space)){
		dx = sign(dx)*-10;
		dy = -jumpPower/1.4;
	}
	dashing = false;
}
if(dashing == false){
dy+=grav;
}
//check for Y collision
if(place_free(x,y+dy)){
	y = y + dy;
}
else{
	while(place_free(x,y+sign(dy))){
		y = y + sign(dy);
	}
	dy = 0;
	if(keyboard_check_pressed(vk_space)){
		dy = -jumpPower;
	}
	usedDash = false;
	dashing = false;
}

//check for dash
if(keyboard_check_pressed(vk_shift) and usedDash == false){
	dashing = true;
	usedDash = true;
	trigger = false;
	if(keyboard_check(ord("W"))){
		keys[0] = true;
		alarm[0] = 10;			
		trigger = true;
	}
	if(keyboard_check(ord("A"))){
		keys[1] = true;
		alarm[0] = 10;	
		trigger = true;
	}
	if(keyboard_check(ord("S"))){
		keys[2] = true;
		alarm[0] = 10;		
		trigger = true;
	}
	if(keyboard_check(ord("D"))){
		keys[3] = true;
		alarm[0] = 10;		
		trigger = true;
	}
	if(!trigger){
		dashing = false;
		usedDash = false;
	}
}

if(dashing){
	dx = 0;
	dy = 0;
	if(keys[0] = true){
		dy -= 20;
	}
	if(keys[1] = true){
		dx -= 20;
	}
	if(keys[2] = true){
		dy += 20;
	}
	if(keys[3] = true){
		dx += 20;
	}

}

if(y > 768){
	x = 64;
	y = 640;
}

if(place_meeting(x, y, obj_death)){
	x = 64;
	y = 640;
}

var inst = instance_place(x,y-dy,obj_enemy)

if(place_meeting(x,y,inst)){
	if(!place_meeting(x,y-2*abs(dy),inst)){
		instance_destroy(inst);
		dy = -jumpPower/1.4;
	}
	else{
		x = 64;
		y = 640;
	}
}


if(x>4950){
	room_goto_next();
	x = 64;
	y = 640;
}

if(!usedDash){
	image_blend = -1;
}
else{
	image_blend = c_yellow;
}

image_speed = sign(abs(dx))/3;