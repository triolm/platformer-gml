sprite_index = sprite_index == spr_buttonPressedSmall? spr_buttonSmall : spr_buttonSmallGray;

if(text != "<-" and int64(text) <= obj_game.level){
	switch(text){
		case("1"):
			room = rm_1;
			break;
		case("2"):
			room = rm_2;
			break;
		case("3"):
			room = rm_3;
			break;
		case("4"):
			room = rm_4;
			break;
		case("5"):
			room = rm_5;
			break;
		case("6"):
			room = rm_6;
			break;
		case("7"):
			room = rm_7;
			break;
		case("8"):
			room = rm_8;
			break;
	}
}
else if (text = "<-"){
	room = rm_start;
}