event_inherited()

//State
if (state != "appearing")
{
	//Speed
	var dist_fraction = .2
	var amount = .075
	var max_spd = 4
	hspd = constant_pos(x, const_x, dist_fraction, amount, max_spd)
	vspd = constant_pos(y, const_y, dist_fraction, amount, max_spd)
}

switch(state)
{
	case "appearing":
		//Speed
		hspd = 6
		vspd = 0
		
		//Appearing
		if (x >= const_x)	
		{
			change_desert_m_state("idle")
			instance_create_layer(x, y, "Particles", obj_light_explosion)
		}
		break
	
	case "idle":
		//Attacking
		if (timer_attack > 0) timer_attack --
		else
		{
			timer_attack = timer_attack_max
			
			change_desert_m_state("attack")
		}
		break
	
	case "attack":
		//Showing laser
		if (frame_check(10))
		{
			shot_laser = true
			for (var i = 0; i < shot_number; i ++)
			{
				var border_sep = 20
				shot_goal_y[i] = random_range(border_sep, room_height - border_sep)
			}
		}
		
		//Attacking
		if (frame_check(attack_frame))
		{
			shot_laser = false
			
			for (var i = 0; i < shot_number; i ++)
			{
				var shot = instance_create_layer(x + shot_sep * side, y, "Instances_2", obj_desert_mage_spell)
				shot.goal_x = shot_goal_x
				shot.goal_y = shot_goal_y[i]
			}
			
			//Push
			push_obj(1, 1, 1, 6, 0)
		}
		
		//Returning to normal
		if (frame_check(a_end)) change_desert_m_state("idle")
		
		break
}