event_inherited()

dragon_dist = distance_to_object(obj_dragon_dad)

switch(state)
{
	case "normal":
		//Speed
		hspd = 0

		if (frame_check(4))
		{ 
			attack_jump_start_speed_with_weight(0, abs(y - ystart), 0)
		}
		
		//Attack
		if (dragon_dist < dragon_dist_to_attack)
		{
			s_bat_attacking_state()
		}
		
		break
		
	case "attacking":
		//Speed
		hspd = 0
		vspd = 0
		
		//Attacking
		if (timer_attack > 0)
		{
			timer_attack --
		}
		else
		{
			instance_create_layer(x, y, layer, obj_screamer_bat_scream)
			timer_attack = timer_attack_max
		}
		
		//Stopping attack
		if (dragon_dist > dragon_dist_to_attack)
		{
			s_bat_normal_state()
		}
		
		break
}