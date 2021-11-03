


event_inherited()

switch(state)
{
	case "normal":
		//Speed
		hspd = run_spd
		
		//Attacking
		if (attacked = false && obj_dragon_dad.y > min_attack_y &&
		abs(x - attack_x) < 17)
		{
			w_cat_attack_state()
		}
		
		break
		
	case "attack":
		//Speed
		//hspd = 0
		
		push_resistance = 1000
		
		//Pausing animation
		if (frame_check(a_end))
		{
			image_spd_mult = 0
		}
		
		//Ending attack
		if (ground = true)
		{
			image_spd_mult = 1
			attacked = true
			w_cat_normal_state()
		}

		break
}