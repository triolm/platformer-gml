switch(room){
	case(rm_start):
		instance_create_layer(672,260,"Instances",obj_button);
		var inst = instance_create_layer(672,420,"Instances",obj_button);
		inst.text = "Levels"
		var inst = instance_create_layer(672,580,"Instances",obj_button);
		inst.text = "Info"
		var inst = instance_create_layer(100,100,"Instances",obj_buttonLvl);
		inst.text = "<-";
		inst.persistent = true;
		break;
	case(rm_levels):
		for(var j = 0; j <= 1; j++){
			for(var i = 0; i <= 3; i++){
				var inst = instance_create_layer(i*192+384,320+150*j,"Instances",obj_buttonLvl);
				inst.text = string(i+j*4+1);
			}
		}
		break;
	case(rm_1):
		if(level < 1){
			level = 1
		}
		break;
	case(rm_2):
		if(level < 2){
			level = 2
		}
		break;
	case(rm_3):
		if(level < 3){
			level = 3
		}
		break;
	case(rm_4):
		if(level < 4){
			level = 4
		}
		break;
	case(rm_5):
		if(level < 5){
			level = 5
		}
		break;
	case(rm_6):
		if(level < 6){
			level = 6
		}
		break;
	case(rm_7):
		if(level < 7){
			level = 7
		}
		break;
	case(rm_8):
		if(level < 8){
			level = 8
		}
		break;
}

