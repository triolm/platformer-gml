switch(text){
	case("Start"):
		room_goto_next();
		break;
	case("Levels"):
		room = rm_levels;
		break;
	case("Info"):
		room = rm_info;
		break;
}
