event_inherited()
fire_x = attack_x - 150

target_spd = .03 * -global.general_speed[0]

//State machine
switch(state)
{
	case "run":
		//Speed
		hspd = -run_spd
		
		//Attacking
		if (x < attack_x && attacked = false)
		{
			archer_aiming_state()
		}
		break
	
	case "aiming":
		//Speed
		hspd = 0
		
		//Target
		target_pos = true
		target_rot += global.target_rot_add
		target_y = clamp(lerp(target_y, obj_dragon_dad.y, target_spd), -100, y)
		
		//Animation reset
		if (frame_check(a_end))
		{
			image_spd = .5
			image_index = a_end - 2
		}
		
		//Shooting arrow
		if (x < fire_x)
		{
			archer_attack_state()
		}
		break
		
	case "attack":
		//Speed
		hspd = 0
		
		//Attacking
		attacked = true
		image_spd_mult = 1
		
		//Running again
		if (frame_check(a_end))
		{
			archer_run_state()
		}
		break
}