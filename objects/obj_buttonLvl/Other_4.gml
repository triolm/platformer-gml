if(text != "<-"){
	sprite_index = obj_game.level >= int64(text)? spr_buttonSmall : spr_buttonSmallGray;
}
else{
	sprite_index = spr_buttonSmall;
}