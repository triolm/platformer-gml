if(text != "<-"){
	sprite_index = obj_game.level >= int64(text)? spr_buttonPressedSmall : spr_buttonPressedSmallGray
}
else{
	sprite_index = spr_buttonPressedSmall;
}