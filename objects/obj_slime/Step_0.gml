event_inherited()

image_spd = 1.11

//State machine
switch(state)
{
	case "charging_jump":
		//Speed
		hspd = 0
		following_dragon_hspeed = false
		
		//Jumping
		if (frame_check(a_end) && attacked = false)
		{
			if (x > attack_pos)
			{
				vspd = -3.75
				hspd = .6 / global.general_speed[0]
				
				slime_jump_state()
			}
			else
			{
				var d_ydist = y - clamp(obj_dragon_dad.y, min_jump_height, 1000)
				d_ydist = clamp(d_ydist, 30, y)
				attacked = true
				attack_jump_start_speed_with_weight(obj_dragon_dad.const_x - x, d_ydist, .2)
				slime_jump_state()
			}
		}
		/*
		dto		360
		w		x
		
		dto * x = w * 360
		x = w * 360 / dto
		*/
		//Wating for reach the ground
		if (ground = false && image_index < 3) //If I'm not on the ground, but I don't jumped in this state
		{
			image_spd_mult = 0
		}
		else image_spd_mult = 1
		break
		
	case "jump":
		//Speed
		
		//Image
		angle_spd = lerp(angle_spd, 10, .05)
		angle += angle_spd
		
		//Animation top
		if (frame_check(a_end))
		{
			image_spd = 0
			image_index = a_end - .5
		}
		
		//Stopping
		if (ground = true)
		{
			angle = 0
			slime_charging_jump_state()
		}
		break
}