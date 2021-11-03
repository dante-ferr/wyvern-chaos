

event_inherited()

//var dragon_xdist = x - obj_dragon_dad.x
var dragon_y = obj_dragon_dad.y

switch(state)
{
	case "normal":
		//Speed
		hspd = run_spd
		
		//Jumping
		if (dragon_y > jump_height + sep_bottom && abs(x - jump_x) < 17 && attacked = false)
		{
			w_orc_attack_state()
		}
		
		break
	
	case "attack":
		/*frame_sm ++
		if (floor(image_index) != last_frame_sm)
		{
			last_frame_sm = floor(image_index)
			show_message(frame_sm)
			frame_sm = 0
		}*/
		//show_message(image_index)
		
		//Speed
		hspd = run_spd
		
		//Jumping
		if (frame_check(11)) attack_jump_start_speed_with_weight(0, jump_height, 0)
		
		var attack_frame = 20
		if (frame_check(attack_frame))
		{
			//Falling down
			if (attack_push = true)
			{
				attack_push = false
				following_dragon_hspeed = true
			
				image_spd_mult = 0
				push_obj(1, 1, 2, 17, 260)
			}
			
			//Continuing animation
			if (ground = true)
			{
				following_dragon_hspeed = false
			
				image_index = attack_frame + 1
				image_spd_mult = 1
				image_spd = 1.5
			}
		}
		
		
		
		//Ending attack
		if (frame_check(a_end))
		{
			w_orc_normal_state()
			image_index = 7
			x += 9 * side
		}
		
		break
}