/// @description Insert description here
// You can write your code in this editor

//draw_text(20,20,string(obj_player.dx));
draw_set_font(fnt_text)
draw_set_halign(fa_center)
if(room == rm_2){
	draw_text(2590,224,"Press Shift\nWhile Holding D");
}

if(room == rm_5){
	draw_text_transformed(2369,256,"W + Shift",1,1,90);
}
 
if(room == rm_info){
	draw_text_transformed(673,80,"Movement",1.2,1.2,0);
	draw_text(683,210,"Arrow Keys or WASD to move\nSpace to jump\nLand on enemies to kill them");
	draw_text_transformed(673,360,"Dashing",1.2,1.2,0);
	draw_text(683,490,"Press shift while pressing one or two\nadjacent arrow or WASD keys to dash\nin that direction");
	draw_text_transformed(683,630,"Tile Set: https://quintino-pixels.itch.io/starry-night",.7,.7,0);
	draw_text_transformed(683,690,"Sprites: https://craftpix.net/freebies/free-pixel-art-tiny-hero-sprites/",.7,.7,0);
	if (point_in_rectangle(mouse_x, mouse_y, 200, 670,1166,710) or point_in_rectangle(mouse_x, mouse_y, 200, 610,1166,650)){
		window_set_cursor(cr_drag);
	}
	else{
		window_set_cursor(cr_arrow);
	}
}
