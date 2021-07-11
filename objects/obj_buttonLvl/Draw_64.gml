if(text == "<-" and room == rm_start){
	x = -100; y = -100;
}
else if(text == "<-"){
	draw_self();
	x = 100; y = 100;
	draw_text(x,y,text);
}
