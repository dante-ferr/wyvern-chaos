event_inherited()

//State machine
switch(state)
{
	case "normal":
		//Speed
		hspd = run_spd * xscale
		
		if (x >= attack_x && xscale = 1)
		{
			orc_attack_state()
		}
		
		break
		
	case "attack":
		//Speed
		hspd = 0
		
		//Trowing axe
		if (frame_check(14))
		{
			var shot = instance_create_layer(x + 10 * -side, y, layer, obj_orc_axe)
			shot.shooter = self
			push_obj(true, true, 2, 9, 180)
		}
		
		//Ending
		if (frame_check(a_end))
		{
			following_dragon_hspeed = false
			orc_normal_state()
			xscale = -1
		}
		
		break
}

/*
100		2
-	=	
x		general_speed

2x = general_speed * 100
x = general_speed * 100 / 2