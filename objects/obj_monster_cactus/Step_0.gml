


event_inherited()

//Image
xscale = lerp(xscale, 1, .125)
yscale = lerp(yscale, 1, .125)

side = 1

//State machine
switch(state)
{
	case "normal":
		if (jump_times >= jump_times_max)
		{
			hspd = run_spd
			
			if (x > room_width + sprite_height) instance_destroy()
		}
		else
		{
			//Pos
			hspd = constant_pos(x, const_x, .2, .075, run_spd)
		
			//Jumping
			if (x > const_x - 5 && x < const_x + 5)
			{
				if (jump_timer > 0)
				{
					jump_timer --
				}
				else
				{
					jump_timer = jump_timer_max
					jump_times ++
				
					m_cactus_jump_charge_state()
				}
			}
		}
		
		break
		
	case "jump_charge":
		//Speed
		hspd = 0
		vspd = 0
		
		//Jumping
		if (frame_check(a_end))
		{
			m_cactus_jump_state()
		}
		break
		
	case "jump":
		//Speed
		hspd = lerp(hspd, -1, .2)
		
		//Image
		if (frame_check(a_end))
		{
			image_index = 15
		}
		
		//Attacking
		var dragon_y = obj_dragon_dad.y
		var y1 = dragon_y + spikes_sep
		var y2 = dragon_y - spikes_sep
		
		//var tol = .6
		if ((y < y1 && attack_times = 0) ||
			(y < y2 && attack_times = 1))
		{
			attack_times ++
			
			//Amplification effect
			xscale = 1.3
			yscale = 1.3
			
			push_obj(true, true, 2, 6, 0)
			
			//Creating the spike
			var shot = instance_create_layer(x, y, "Instances_3", obj_monster_cactus_spike)
			shot.shooter = self
		}
		
		//Returning to normal state
		if (ground)
		{
			attack_times = 0
			image_spd_mult = 1
			
			m_cactus_normal_state()
		}
		
		break
}