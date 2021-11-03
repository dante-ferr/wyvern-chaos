


event_inherited()

dragon_ydist = abs(obj_dragon_dad.y - y)
var start_jump_frame = 8
var jump_frame = 12
attack_x_jump = attack_x + (-global.general_speed[0]) * ((jump_frame - start_jump_frame) / (image_spd * global.default_fps))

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
			
				if (abs(attack_x_jump - x) < 10)	//Near to const_x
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
				
						d_warrior_jump_state()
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
		//Speed
		if (frame_check(jump_frame))
		{
			dragon_y = obj_dragon_dad.y
			
			//Speed
			attack_jump_start_speed_with_weight(0, abs(y - dragon_y) + 20, 0)
			hspd = .8
			
			instance_create_layer(x, y + 3, "Particles", obj_explosion_2)
		}
		
		//Image
		if (frame_check(a_end))
		{
			image_spd_mult = 0
		}
		
		//Attacking
		if (image_index > jump_frame)
		{
			following_dragon_hspeed = true
			if (abs(y - dragon_y) < 10)
			{
				image_spd_mult = 1
				//var dy_div_js = dragon_ydist / jump_spd 
				//image_spd = (dy_div_js + dy_div_js * weight) * 6 * 3
				d_warrior_attack_state()
			}
		}
		else following_dragon_hspeed = false
		
		break
		
	case "attack":
		//Image
		
		//Attack push
		if (frame_check(18) && attack_push = true)
		{
			push_resistance = .2
			push_obj(true, true, 3, 6.5, 162)
			image_spd = 1.6
			push_resistance = 1000
			
			attack_push = false
		}
		
		//Reset animation
		if (frame_check(22))
		{
			image_index = 18
		}
		
		//Hspd slow down
		hspd = lerp(hspd, 0, .04)
		
		//Walking again
		if (ground = true)
		{
			image_spd_mult = 1
			
			d_warrior_normal_state()
		}
		break
}