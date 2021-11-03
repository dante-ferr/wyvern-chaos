


event_inherited()

dragon_ydist = abs(obj_dragon_dad.y - y)
var start_jump_frame = 8
var jump_frame = 12
const_x = const_x_start + (-global.general_speed[0]) * ((jump_frame - start_jump_frame) / (jump_is * global.default_fps))

//State machine
switch(state)
{
	case "normal":
		//Jumping
		if (ground = true)
		{
			if (jump_times < jump_times_max)
			{
				//Speed
				hspd = constant_pos(x, const_x, .2, .075, run_spd)
				
				//Image
				side = 1
				auto_side = false
				
				if (abs(const_x - x) < 7)	//Near to attack_x
				{
					//Jumping
					if (jump_timer > 0)
					{
						jump_timer --
					}
					else
					{
						jump_times ++
						jump_timer = jump_timer_max
				
						knight_jump_state()
					}
				}
			}
			else
			{
				//Speed
				hspd = -run_spd
			
				//Image
				auto_side = true
			}
		}
		break
		
	case "jump":
		if (frame_check(jump_frame))
		{
			dragon_y = clamp(obj_dragon_dad.y, 72, global.floor_y[0])
			attack_jump_start_speed_with_weight(0, abs(y - dragon_y) + 20, 0)
			hspd = .825
			
			instance_create_layer(x, y + 3, "Particles", obj_explosion_2)
		}
		
		if (frame_check(a_end))
		{
			image_spd_mult = 0
			image_speed = 0
		}
		
		//Attacking
		if (image_index > jump_frame)
		{
			following_dragon_hspeed = true
			if (abs(y - dragon_y) < 30)
			{
				image_spd_mult = 1
				//var dy_div_js = dragon_ydist / jump_spd 
				//image_spd = (dy_div_js + dy_div_js * weight) * 6 * 3
				knight_attack_state()
			}
		}
		else
		{
			following_dragon_hspeed = false
		}
		
		break
		
	case "attack":
		//Push
		if (frame_check(19))
		{
			push_obj(true, true, 2, 4, 150)
			following_dragon_hspeed = false
			
			weight = start_weight
			height = y - global.floor_y[0]
		}
		
		//Stopping animation
		if (frame_check(a_end)) 
		{
			image_spd_mult = 0
		}
		
		//Hspd slow down
		hspd = lerp(hspd, 0, .05)
		
		//Falling
		if (ground = true && image_index > a_end - 3)
		{
			//Ground attack or walk again
			knight_fall_state()
			
			height = noone
			image_spd_mult = 1
		}
		else //Semi static vspd
		{
			vspd = lerp(vspd, 0, .05)
		}
		break
		
	case "fall":
		//Speed
		hspd = 0
		vspd = 0
		
		//Walking again
		if (frame_check(a_end) || x < -15)
		{
			knight_normal_state()
		}
		break
}